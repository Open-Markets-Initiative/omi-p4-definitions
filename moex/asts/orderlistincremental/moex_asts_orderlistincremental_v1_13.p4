// P4_16 (v1model) definition for: Moex Asts OrderListIncremental Simba v1.13
// 
// Protocol:
//   Organization: Moscow Exchange
//   Protocol: SIMBA ASTS Order List Refresh
//   Encoding: SIMBA
//   Version: 1.13
//   Date: 2/28/2023
//   Specification: sbe_asts_marketdata_user_guide_eng_v_1.13.pdf
// 
// Byte order: little (P4 extracts in network/big-endian order)
// 
// Script:
//   Generator: 1.0.0.0
//   License: MIT No Attribution
//   Authors: Omi Developers
// 
// Copyright (c) 2026 Scaled Sources LLC.  https://www.scaledsources.com
// 
// The protocol compiler technologies used to produce this file are the subject of
// patents owned by Scaled Sources LLC.  Those patent rights are retained and are
// not transferred by this contribution:
//   https://patents.google.com/patent/US12101388B2/en
//   https://patents.google.com/patent/US20240419416A1/en
//   https://patents.google.com/patent/US20260368281A1/en
// 
// Open Markets Initiative website: https://openmarketsinitiative.com

#include <core.p4>
#include <v1model.p4>

#define MAX_MESSAGES 64
#define FORWARD_PORT 1

header market_data_packet_header_t {
    bit<32> msg_seq_num;
    bit<16> msg_size;
    bit<16> msg_flags;
    bit<64> sending_time;
    bit<64> transact_time;
    bit<32> exchange_trading_session_id;
    bit<16> block_length;
    bit<16> template_id;
    bit<16> schema_id;
    bit<16> version;
}

header best_prices_message_t {
    bit<16> block_length;
    bit<8> num_in_group;
}

header best_prices_message_best_prices_message_no_m_d_entries_group_t {
    bit<64> mkt_bid_px;
    bit<64> mkt_offer_px;
    bit<64> mkt_bid_size;
    bit<64> mkt_offer_size;
    bit<32> board;
    bit<96> symbol;
}

header order_update_message_t {
    bit<64> md_entry_id;
    bit<64> md_entry_px;
    bit<64> md_entry_size;
    bit<32> md_flags;
    bit<32> rpt_seq_optional;
    bit<8> md_update_action;
    bit<8> md_entry_type;
    bit<32> board;
    bit<96> symbol;
}

header order_execution_message_t {
    bit<64> md_entry_id;
    bit<64> md_entry_px;
    bit<64> md_entry_size;
    bit<64> last_px;
    bit<64> last_qty;
    bit<64> trade_id;
    bit<32> md_flags;
    bit<32> rpt_seq_optional;
    bit<8> md_update_action;
    bit<8> md_entry_type;
    bit<32> board;
    bit<96> symbol;
}

header trade_message_t {
    bit<64> last_px;
    bit<64> last_qty;
    bit<64> trade_id;
    bit<32> md_flags;
    bit<32> rpt_seq_optional;
    bit<8> md_update_action;
    bit<32> board;
    bit<96> symbol;
}

struct metadata_t {
    bit<1> dispatched;
    bit<8> best_prices_message_best_prices_message_no_m_d_entries_group_remaining;
}

struct headers_t {
    market_data_packet_header_t market_data_packet_header;
    best_prices_message_t best_prices_message;
    best_prices_message_best_prices_message_no_m_d_entries_group_t best_prices_message_best_prices_message_no_m_d_entries_group[MAX_MESSAGES];
    order_update_message_t order_update_message;
    order_execution_message_t order_execution_message;
    trade_message_t trade_message;
}

parser MoexAstsOrderlistincrementalParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.market_data_packet_header);
        transition select(hdr.market_data_packet_header.template_id) {
            16w0x100: parse_heartbeat_message;
            16w0x300: parse_best_prices_message;
            16w0x400: parse_empty_book_message;
            16w0x500: parse_order_update_message;
            16w0x600: parse_order_execution_message;
            16w0x1000: parse_trade_message;
            default: accept;
        }
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_best_prices_message {
        packet.extract(hdr.best_prices_message);
        meta.dispatched = 1;
        meta.best_prices_message_best_prices_message_no_m_d_entries_group_remaining = hdr.best_prices_message.num_in_group;
        transition select(meta.best_prices_message_best_prices_message_no_m_d_entries_group_remaining) {
            8w0: accept;
            default: parse_best_prices_message_best_prices_message_no_m_d_entries_group;
        }
    }

    state parse_best_prices_message_best_prices_message_no_m_d_entries_group {
        packet.extract(hdr.best_prices_message_best_prices_message_no_m_d_entries_group.next);
        meta.best_prices_message_best_prices_message_no_m_d_entries_group_remaining = meta.best_prices_message_best_prices_message_no_m_d_entries_group_remaining - 1;
        transition select(meta.best_prices_message_best_prices_message_no_m_d_entries_group_remaining) {
            8w0: accept;
            default: parse_best_prices_message_best_prices_message_no_m_d_entries_group;
        }
    }

    state parse_empty_book_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_update_message {
        packet.extract(hdr.order_update_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_execution_message {
        packet.extract(hdr.order_execution_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trade_message {
        packet.extract(hdr.trade_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control MoexAstsOrderlistincrementalVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsOrderlistincrementalIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control MoexAstsOrderlistincrementalEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control MoexAstsOrderlistincrementalComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsOrderlistincrementalDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.market_data_packet_header);
        packet.emit(hdr.best_prices_message);
        packet.emit(hdr.best_prices_message_best_prices_message_no_m_d_entries_group);
        packet.emit(hdr.order_update_message);
        packet.emit(hdr.order_execution_message);
        packet.emit(hdr.trade_message);
    }
}

V1Switch(
    MoexAstsOrderlistincrementalParser(),
    MoexAstsOrderlistincrementalVerifyChecksum(),
    MoexAstsOrderlistincrementalIngress(),
    MoexAstsOrderlistincrementalEgress(),
    MoexAstsOrderlistincrementalComputeChecksum(),
    MoexAstsOrderlistincrementalDeparser()
) main;
