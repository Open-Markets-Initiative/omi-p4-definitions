// P4_16 (v1model) definition for: Nyse ArcaEquities ArcaBook Xdp v1.9.a
// 
// Protocol:
//   Organization: New York Stock Exchange
//   Protocol: ArcaBook
//   Encoding: Exchange Data Publisher
//   Version: 1.9.a
//   Date: 03/24/2014
//   Specification: XDP_Depth_of_Book_Client_Spec.pdf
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

header packet_header_t {
    bit<16> packet_size;
    bit<8> delivery_flag;
    bit<8> message_count;
    bit<32> sequence_number;
    bit<32> seconds;
    bit<32> nanoseconds;
}

header packet_header_message_t {
    bit<16> message_size;
    bit<16> message_type;
}

header sequence_number_reset_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<8> product_id;
    bit<8> channel_id;
}

header source_time_reference_message_t {
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> source_time;
}

header heartbeat_response_message_t {
    bit<80> source_id;
}

header retransmission_request_message_t {
    bit<32> begin_seq_num;
    bit<32> end_seq_num;
    bit<80> source_id;
    bit<8> product_id;
    bit<8> channel_id;
}

header refresh_request_message_t {
    bit<32> symbol_index;
    bit<80> source_id;
    bit<8> product_id;
    bit<8> channel_id;
}

header request_response_message_t {
    bit<32> request_seq_num;
    bit<32> begin_seq_num;
    bit<32> end_seq_num;
    bit<80> source_id;
    bit<8> product_id;
    bit<8> channel_id;
    bit<8> status;
}

header symbol_index_mapping_request_message_t {
    bit<32> symbol_index;
    bit<80> source_id;
    bit<8> product_id;
    bit<8> channel_id;
    bit<8> retransmit_method;
}

header symbol_index_mapping_message_t {
    bit<32> symbol_index;
    bit<88> symbol;
    bit<8> filler;
    bit<16> market_id;
    bit<8> system_id;
    bit<8> exchange_code;
    bit<8> price_scale_code;
    bit<8> security_type;
    bit<16> uot;
    bit<32> prev_close_price;
    bit<32> prev_close_volume;
    bit<8> price_resolution;
    bit<8> round_lot;
}

header vendor_mapping_message_t {
    bit<32> symbol_index;
    bit<64> vendor_id;
    bit<160> vendor_id_2;
    bit<8> vendor;
}

header message_unavailable_message_t {
    bit<32> begin_seq_num;
    bit<32> end_seq_num;
    bit<8> product_id;
    bit<8> channel_id;
}

header symbol_clear_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> next_source_seq_num;
}

header trading_session_change_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<5> reserved;
    bit<1> ok_for_late_hours;
    bit<1> ok_for_national_hours_core;
    bit<1> ok_for_morning_hours;
}

header security_status_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<8> security_status;
    bit<8> halt_condition;
}

header refresh_header_message_t {
    bit<16> current_refresh_pkt;
    bit<16> total_refresh_pkts;
}

header add_order_message_t {
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<32> price;
    bit<32> volume;
    bit<8> side;
    bit<8> order_idgtc_indicator;
    bit<8> trade_session;
}

header attributed_add_order_message_t {
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<32> price;
    bit<32> volume;
    bit<8> side;
    bit<8> order_idgtc_indicator;
    bit<8> trade_session;
    bit<40> firm_id;
}

header modify_order_message_t {
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<32> price;
    bit<32> volume;
    bit<8> side;
    bit<8> order_idgtc_indicator;
    bit<8> reason_code;
}

header delete_order_message_t {
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<8> side;
    bit<8> order_idgtc_indicator;
    bit<8> reason_code;
}

header execution_message_t {
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<32> price;
    bit<32> volume;
    bit<8> order_idgtc_indicator;
    bit<8> reason_code;
    bit<32> trade_id;
}

header add_order_refresh_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<32> price;
    bit<32> volume;
    bit<8> side;
    bit<8> order_idgtc_indicator;
    bit<8> trade_session;
}

header attributed_add_order_refresh_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> order_id;
    bit<32> price;
    bit<32> volume;
    bit<8> side;
    bit<8> order_idgtc_indicator;
    bit<8> trade_session;
    bit<40> firm_id;
}

header imbalance_message_t {
    bit<32> source_time;
    bit<32> source_time_ns;
    bit<32> symbol_index;
    bit<32> symbol_seq_num;
    bit<32> reference_price;
    bit<32> paired_qty;
    bit<32> total_imbalance_qty;
    bit<32> market_imbalance_qty;
    bit<16> auction_time;
    bit<8> auction_type;
    bit<8> imbalance_side;
    bit<32> continuous_book_clearing_price;
    bit<32> closing_only_clearing_price;
    bit<32> ssr_filing_price;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    packet_header_t packet_header;
    packet_header_message_t packet_header_message[MAX_MESSAGES];
    sequence_number_reset_message_t sequence_number_reset_message[MAX_MESSAGES];
    source_time_reference_message_t source_time_reference_message[MAX_MESSAGES];
    heartbeat_response_message_t heartbeat_response_message[MAX_MESSAGES];
    retransmission_request_message_t retransmission_request_message[MAX_MESSAGES];
    refresh_request_message_t refresh_request_message[MAX_MESSAGES];
    request_response_message_t request_response_message[MAX_MESSAGES];
    symbol_index_mapping_request_message_t symbol_index_mapping_request_message[MAX_MESSAGES];
    symbol_index_mapping_message_t symbol_index_mapping_message[MAX_MESSAGES];
    vendor_mapping_message_t vendor_mapping_message[MAX_MESSAGES];
    message_unavailable_message_t message_unavailable_message[MAX_MESSAGES];
    symbol_clear_message_t symbol_clear_message[MAX_MESSAGES];
    trading_session_change_message_t trading_session_change_message[MAX_MESSAGES];
    security_status_message_t security_status_message[MAX_MESSAGES];
    refresh_header_message_t refresh_header_message[MAX_MESSAGES];
    add_order_message_t add_order_message[MAX_MESSAGES];
    attributed_add_order_message_t attributed_add_order_message[MAX_MESSAGES];
    modify_order_message_t modify_order_message[MAX_MESSAGES];
    delete_order_message_t delete_order_message[MAX_MESSAGES];
    execution_message_t execution_message[MAX_MESSAGES];
    add_order_refresh_message_t add_order_refresh_message[MAX_MESSAGES];
    attributed_add_order_refresh_message_t attributed_add_order_refresh_message[MAX_MESSAGES];
    imbalance_message_t imbalance_message[MAX_MESSAGES];
}

parser ArcaequitiesArcabookParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.packet_header);
        transition select(hdr.packet_header.message_count) {
            8w0: parse_packet_header_message_empty;
            default: parse_packet_header_message;
        }
    }

    state parse_packet_header_message {
        packet.extract(hdr.packet_header_message.next);
        transition select(hdr.packet_header_message.last.message_type) {
            16w0x100: parse_sequence_number_reset_message;
            16w0x200: parse_source_time_reference_message;
            16w0xc00: parse_heartbeat_response_message;
            16w0xa00: parse_retransmission_request_message;
            16w0xf00: parse_refresh_request_message;
            16w0xb00: parse_request_response_message;
            16w0xd00: parse_symbol_index_mapping_request_message;
            16w0x300: parse_symbol_index_mapping_message;
            16w0x400: parse_vendor_mapping_message;
            16w0x1f00: parse_message_unavailable_message;
            16w0x2000: parse_symbol_clear_message;
            16w0x2100: parse_trading_session_change_message;
            16w0x2200: parse_security_status_message;
            16w0x2300: parse_refresh_header_message;
            16w0x6400: parse_add_order_message;
            16w0x6b00: parse_attributed_add_order_message;
            16w0x6500: parse_modify_order_message;
            16w0x6600: parse_delete_order_message;
            16w0x6700: parse_execution_message;
            16w0x6a00: parse_add_order_refresh_message;
            16w0x6c00: parse_attributed_add_order_refresh_message;
            16w0x6900: parse_imbalance_message;
            default: accept;
        }
    }

    state parse_sequence_number_reset_message {
        packet.extract(hdr.sequence_number_reset_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_source_time_reference_message {
        packet.extract(hdr.source_time_reference_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_heartbeat_response_message {
        packet.extract(hdr.heartbeat_response_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_retransmission_request_message {
        packet.extract(hdr.retransmission_request_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_refresh_request_message {
        packet.extract(hdr.refresh_request_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_request_response_message {
        packet.extract(hdr.request_response_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_symbol_index_mapping_request_message {
        packet.extract(hdr.symbol_index_mapping_request_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_symbol_index_mapping_message {
        packet.extract(hdr.symbol_index_mapping_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_vendor_mapping_message {
        packet.extract(hdr.vendor_mapping_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_message_unavailable_message {
        packet.extract(hdr.message_unavailable_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_symbol_clear_message {
        packet.extract(hdr.symbol_clear_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_trading_session_change_message {
        packet.extract(hdr.trading_session_change_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_security_status_message {
        packet.extract(hdr.security_status_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_refresh_header_message {
        packet.extract(hdr.refresh_header_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_add_order_message {
        packet.extract(hdr.add_order_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_attributed_add_order_message {
        packet.extract(hdr.attributed_add_order_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_modify_order_message {
        packet.extract(hdr.modify_order_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_delete_order_message {
        packet.extract(hdr.delete_order_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_execution_message {
        packet.extract(hdr.execution_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_add_order_refresh_message {
        packet.extract(hdr.add_order_refresh_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_attributed_add_order_refresh_message {
        packet.extract(hdr.attributed_add_order_refresh_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_imbalance_message {
        packet.extract(hdr.imbalance_message.next);
        meta.dispatched = 1;
        transition parse_packet_header_message;
    }

    state parse_packet_header_message_empty {
        meta.dispatched = 1;
        transition accept;
    }

}

control ArcaequitiesArcabookVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control ArcaequitiesArcabookIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control ArcaequitiesArcabookEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control ArcaequitiesArcabookComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control ArcaequitiesArcabookDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.packet_header);
        packet.emit(hdr.packet_header_message);
        packet.emit(hdr.sequence_number_reset_message);
        packet.emit(hdr.source_time_reference_message);
        packet.emit(hdr.heartbeat_response_message);
        packet.emit(hdr.retransmission_request_message);
        packet.emit(hdr.refresh_request_message);
        packet.emit(hdr.request_response_message);
        packet.emit(hdr.symbol_index_mapping_request_message);
        packet.emit(hdr.symbol_index_mapping_message);
        packet.emit(hdr.vendor_mapping_message);
        packet.emit(hdr.message_unavailable_message);
        packet.emit(hdr.symbol_clear_message);
        packet.emit(hdr.trading_session_change_message);
        packet.emit(hdr.security_status_message);
        packet.emit(hdr.refresh_header_message);
        packet.emit(hdr.add_order_message);
        packet.emit(hdr.attributed_add_order_message);
        packet.emit(hdr.modify_order_message);
        packet.emit(hdr.delete_order_message);
        packet.emit(hdr.execution_message);
        packet.emit(hdr.add_order_refresh_message);
        packet.emit(hdr.attributed_add_order_refresh_message);
        packet.emit(hdr.imbalance_message);
    }
}

V1Switch(
    ArcaequitiesArcabookParser(),
    ArcaequitiesArcabookVerifyChecksum(),
    ArcaequitiesArcabookIngress(),
    ArcaequitiesArcabookEgress(),
    ArcaequitiesArcabookComputeChecksum(),
    ArcaequitiesArcabookDeparser()
) main;
