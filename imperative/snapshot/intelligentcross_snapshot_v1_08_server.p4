// P4_16 (v1model) definition for: Imperative Snapshot Aspen v1.08
// 
// Protocol:
//   Organization: Imperative Execution
//   Protocol: Intelligent Cross Tcp Snapshot
//   Encoding: Aspen
//   Version: 1.08
//   Date: 12/14/2021
//   Specification: IntelligentCross IQX Market Data Rerequest Specification v1.08.pdf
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

header server_packet_header_t {
    bit<16> length;
    bit<8> server_message_type;
}

header successful_login_message_t {
    bit<72> market_day_identifier;
    bit<8> feed_identifier;
    bit<160> login_sequence;
}

header login_reject_message_t {
    bit<8> reason_code;
}

header binary_data_message_t {
    bit<8> message_type;
}

header end_of_snapshot_message_t {
    bit<64> sequence;
}

header market_event_message_t {
    bit<16> reserved_2;
    bit<64> timestamp;
    bit<8> event;
}

header symbol_information_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<88> symbol;
    bit<8> listing_market;
    bit<8> reserved_1;
    bit<32> round_lot_size;
}

header symbol_state_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<88> symbol;
    bit<8> state_;
    bit<8> reserved_1;
    bit<32> info;
}

header new_order_add_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<64> order_id;
    bit<8> side;
    bit<32> shares;
    bit<88> symbol;
    bit<64> price;
    bit<32> reserved_4;
}

header order_partial_cancel_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> shares_canceled;
}

header order_cancel_all_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<64> order_id;
}

header order_updated_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> shares;
    bit<64> price;
}

header order_executed_message_t {
    bit<16> symbol_id;
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> shares;
    bit<64> execution_id;
    bit<8> reserved_1;
    bit<64> price;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    server_packet_header_t server_packet_header;
    successful_login_message_t successful_login_message;
    login_reject_message_t login_reject_message;
    binary_data_message_t binary_data_message;
    end_of_snapshot_message_t end_of_snapshot_message;
    market_event_message_t market_event_message;
    symbol_information_message_t symbol_information_message;
    symbol_state_message_t symbol_state_message;
    new_order_add_message_t new_order_add_message;
    order_partial_cancel_message_t order_partial_cancel_message;
    order_cancel_all_message_t order_cancel_all_message;
    order_updated_message_t order_updated_message;
    order_executed_message_t order_executed_message;
}

parser IntelligentcrossSnapshotServerParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.server_packet_header);
        transition select(hdr.server_packet_header.server_message_type) {
            8w0x41: parse_successful_login_message;
            8w0x4a: parse_login_reject_message;
            8w0x53: parse_binary_data_message;
            default: accept;
        }
    }

    state parse_successful_login_message {
        packet.extract(hdr.successful_login_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_reject_message {
        packet.extract(hdr.login_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_binary_data_message {
        packet.extract(hdr.binary_data_message);
        meta.dispatched = 1;
        transition select(hdr.binary_data_message.message_type) {
            8w0x58: parse_end_of_snapshot_message;
            8w0x41: parse_market_event_message;
            8w0x42: parse_symbol_information_message;
            8w0x43: parse_symbol_state_message;
            8w0x44: parse_new_order_add_message;
            8w0x46: parse_order_partial_cancel_message;
            8w0x47: parse_order_cancel_all_message;
            8w0x48: parse_order_updated_message;
            8w0x4a: parse_order_executed_message;
            default: accept;
        }
    }

    state parse_end_of_snapshot_message {
        packet.extract(hdr.end_of_snapshot_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_market_event_message {
        packet.extract(hdr.market_event_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_symbol_information_message {
        packet.extract(hdr.symbol_information_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_symbol_state_message {
        packet.extract(hdr.symbol_state_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_new_order_add_message {
        packet.extract(hdr.new_order_add_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_partial_cancel_message {
        packet.extract(hdr.order_partial_cancel_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_cancel_all_message {
        packet.extract(hdr.order_cancel_all_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_updated_message {
        packet.extract(hdr.order_updated_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_executed_message {
        packet.extract(hdr.order_executed_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control IntelligentcrossSnapshotServerVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IntelligentcrossSnapshotServerIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control IntelligentcrossSnapshotServerEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control IntelligentcrossSnapshotServerComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IntelligentcrossSnapshotServerDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.server_packet_header);
        packet.emit(hdr.successful_login_message);
        packet.emit(hdr.login_reject_message);
        packet.emit(hdr.binary_data_message);
        packet.emit(hdr.end_of_snapshot_message);
        packet.emit(hdr.market_event_message);
        packet.emit(hdr.symbol_information_message);
        packet.emit(hdr.symbol_state_message);
        packet.emit(hdr.new_order_add_message);
        packet.emit(hdr.order_partial_cancel_message);
        packet.emit(hdr.order_cancel_all_message);
        packet.emit(hdr.order_updated_message);
        packet.emit(hdr.order_executed_message);
    }
}

V1Switch(
    IntelligentcrossSnapshotServerParser(),
    IntelligentcrossSnapshotServerVerifyChecksum(),
    IntelligentcrossSnapshotServerIngress(),
    IntelligentcrossSnapshotServerEgress(),
    IntelligentcrossSnapshotServerComputeChecksum(),
    IntelligentcrossSnapshotServerDeparser()
) main;
