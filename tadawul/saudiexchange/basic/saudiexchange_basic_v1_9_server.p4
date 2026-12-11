// P4_16 (v1model) definition for: Tadawul SaudiExchange Basic Itch v1.9
// 
// Protocol:
//   Organization: Saudi Exchange
//   Protocol: Basic Itch
//   Encoding: Itch
//   Version: 1.9
//   Date: 4/3/2025
//   Specification: Tadawul Specification - X-stream ITCH Specification v1-9_released.pdf
// 
// Byte order: big (P4 extracts in network/big-endian order)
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

header server_packet_header_t {
    bit<16> packet_length;
    bit<8> server_packet_type;
}

header login_accepted_packet_t {
    bit<80> accepted_session;
    bit<160> accepted_sequence_number;
}

header login_rejected_packet_t {
    bit<8> reject_reason_code;
}

header sequenced_data_packet_t {
    bit<8> sequenced_message_type;
}

header timestamp_seconds_message_t {
    bit<32> second;
}

header system_event_message_t {
    bit<32> nanoseconds;
    bit<160> group;
    bit<8> event_code;
    bit<32> orderbook;
}

header price_tick_size_message_t {
    bit<32> nanoseconds;
    bit<32> price_tick_size_table_id;
    bit<32> price_tick_size;
    bit<32> price_start;
}

header quantity_tick_size_message_t {
    bit<32> nanoseconds;
    bit<32> quantity_tick_size_table_id;
    bit<64> quantity_tick_size;
    bit<64> quantity_start;
}

header orderbook_directory_message_t {
    bit<32> nanoseconds;
    bit<32> orderbook;
    bit<96> isin;
    bit<800> sec_code;
    bit<24> currency;
    bit<160> group;
    bit<64> minimum_quantity;
    bit<32> quantity_tick_size_table_id;
    bit<32> price_tick_size_table_id;
    bit<32> price_decimals;
    bit<32> delisting_or_maturity_date;
    bit<80> quotation_basis;
    bit<96> instrument;
    bit<32> underlying_orderbook;
    bit<32> strike_price;
    bit<32> strike_interval;
    bit<32> strike_price_decimal;
    bit<8> put_call;
    bit<32> yield_decimals;
    bit<32> open_interest;
}

header orderbook_trading_action_message_t {
    bit<32> nanoseconds;
    bit<32> orderbook;
    bit<8> trading_state;
    bit<8> trading_action_reason;
}

header trade_message_t {
    bit<32> nanoseconds;
    bit<64> executed_quantity;
    bit<32> orderbook;
    bit<8> printable;
    bit<32> execution_price;
    bit<64> match_number;
    bit<8> trade_indicator;
    bit<32> execution_yield;
}

header best_bid_offer_message_t {
    bit<32> nanoseconds;
    bit<32> orderbook;
    bit<32> best_bid;
    bit<64> best_bid_size;
    bit<32> best_offer;
    bit<64> best_offer_size;
}

header orderbook_price_message_t {
    bit<32> nanoseconds;
    bit<32> orderbook;
    bit<32> price;
    bit<8> price_type;
    bit<8> orderbook_price_reason;
}

header index_member_directory_message_t {
    bit<32> nanoseconds;
    bit<32> index_orderbook;
    bit<32> member_orderbook;
    bit<32> weight;
}

header index_value_message_t {
    bit<32> nanoseconds;
    bit<32> orderbook;
    bit<64> value;
}

header debug_packet_debug_text_t {
    varbit<2048> debug_text;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    server_packet_header_t server_packet_header;
    login_accepted_packet_t login_accepted_packet;
    login_rejected_packet_t login_rejected_packet;
    sequenced_data_packet_t sequenced_data_packet;
    timestamp_seconds_message_t timestamp_seconds_message;
    system_event_message_t system_event_message;
    price_tick_size_message_t price_tick_size_message;
    quantity_tick_size_message_t quantity_tick_size_message;
    orderbook_directory_message_t orderbook_directory_message;
    orderbook_trading_action_message_t orderbook_trading_action_message;
    trade_message_t trade_message;
    best_bid_offer_message_t best_bid_offer_message;
    orderbook_price_message_t orderbook_price_message;
    index_member_directory_message_t index_member_directory_message;
    index_value_message_t index_value_message;
    debug_packet_debug_text_t debug_packet_debug_text;
}

parser SaudiexchangeBasicServerParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.server_packet_header);
        transition select(hdr.server_packet_header.server_packet_type) {
            8w0x2b: parse_debug_packet;
            8w0x41: parse_login_accepted_packet;
            8w0x4a: parse_login_rejected_packet;
            8w0x53: parse_sequenced_data_packet;
            8w0x48: parse_server_heartbeat;
            8w0x5a: parse_end_of_session;
            default: accept;
        }
    }

    state parse_debug_packet {
        meta.dispatched = 1;
        packet.extract(hdr.debug_packet_debug_text, (bit<32>)hdr.server_packet_header.packet_length * 8);
        transition accept;
    }

    state parse_login_accepted_packet {
        packet.extract(hdr.login_accepted_packet);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_rejected_packet {
        packet.extract(hdr.login_rejected_packet);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_sequenced_data_packet {
        packet.extract(hdr.sequenced_data_packet);
        meta.dispatched = 1;
        transition select(hdr.sequenced_data_packet.sequenced_message_type) {
            8w0x54: parse_timestamp_seconds_message;
            8w0x53: parse_system_event_message;
            8w0x4c: parse_price_tick_size_message;
            8w0x4d: parse_quantity_tick_size_message;
            8w0x52: parse_orderbook_directory_message;
            8w0x48: parse_orderbook_trading_action_message;
            8w0x50: parse_trade_message;
            8w0x51: parse_best_bid_offer_message;
            8w0x58: parse_orderbook_price_message;
            8w0x59: parse_index_member_directory_message;
            8w0x5a: parse_index_value_message;
            default: accept;
        }
    }

    state parse_timestamp_seconds_message {
        packet.extract(hdr.timestamp_seconds_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_system_event_message {
        packet.extract(hdr.system_event_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_price_tick_size_message {
        packet.extract(hdr.price_tick_size_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_quantity_tick_size_message {
        packet.extract(hdr.quantity_tick_size_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_orderbook_directory_message {
        packet.extract(hdr.orderbook_directory_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_orderbook_trading_action_message {
        packet.extract(hdr.orderbook_trading_action_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trade_message {
        packet.extract(hdr.trade_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_best_bid_offer_message {
        packet.extract(hdr.best_bid_offer_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_orderbook_price_message {
        packet.extract(hdr.orderbook_price_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_index_member_directory_message {
        packet.extract(hdr.index_member_directory_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_index_value_message {
        packet.extract(hdr.index_value_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_heartbeat {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_end_of_session {
        meta.dispatched = 1;
        transition accept;
    }

}

control SaudiexchangeBasicServerVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control SaudiexchangeBasicServerIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control SaudiexchangeBasicServerEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control SaudiexchangeBasicServerComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control SaudiexchangeBasicServerDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.server_packet_header);
        packet.emit(hdr.debug_packet_debug_text);
        packet.emit(hdr.login_accepted_packet);
        packet.emit(hdr.login_rejected_packet);
        packet.emit(hdr.sequenced_data_packet);
        packet.emit(hdr.timestamp_seconds_message);
        packet.emit(hdr.system_event_message);
        packet.emit(hdr.price_tick_size_message);
        packet.emit(hdr.quantity_tick_size_message);
        packet.emit(hdr.orderbook_directory_message);
        packet.emit(hdr.orderbook_trading_action_message);
        packet.emit(hdr.trade_message);
        packet.emit(hdr.best_bid_offer_message);
        packet.emit(hdr.orderbook_price_message);
        packet.emit(hdr.index_member_directory_message);
        packet.emit(hdr.index_value_message);
    }
}

V1Switch(
    SaudiexchangeBasicServerParser(),
    SaudiexchangeBasicServerVerifyChecksum(),
    SaudiexchangeBasicServerIngress(),
    SaudiexchangeBasicServerEgress(),
    SaudiexchangeBasicServerComputeChecksum(),
    SaudiexchangeBasicServerDeparser()
) main;
