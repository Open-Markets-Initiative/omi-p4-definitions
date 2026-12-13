// P4_16 (v1model) definition for: NseIndia NseIx Recovery Tbt v1.4
// 
// Protocol:
//   Organization: National Stock Exchange of India Ltd
//   Protocol: Mtbt Tick Data Recovery
//   Encoding: Tbt
//   Version: 1.4
//   Date: 1/28/2026
//   Specification: NSEIFSCMTBTAPIv1_4_2_20260324142815.pdf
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

header stream_header_t {
    bit<16> message_length;
    bit<16> stream_id;
    bit<32> sequence_number;
    bit<8> message_type;
}

header new_order_message_t {
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> token;
    bit<8> order_type;
    bit<32> price;
    bit<32> quantity;
}

header order_modification_message_t {
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> token;
    bit<8> order_type;
    bit<32> price;
    bit<32> quantity;
}

header order_cancellation_message_t {
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> token;
    bit<8> order_type;
    bit<32> price;
    bit<32> quantity;
}

header trade_message_t {
    bit<64> timestamp;
    bit<64> buy_order_id;
    bit<64> sell_order_id;
    bit<32> token;
    bit<32> trade_price;
    bit<32> trade_quantity;
}

header new_spread_order_message_t {
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> token;
    bit<8> order_type;
    bit<32> price;
    bit<32> quantity;
}

header spread_order_modification_message_t {
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> token;
    bit<8> order_type;
    bit<32> price;
    bit<32> quantity;
}

header spread_order_cancellation_message_t {
    bit<64> timestamp;
    bit<64> order_id;
    bit<32> token;
    bit<8> order_type;
    bit<32> price;
    bit<32> quantity;
}

header spread_trade_message_t {
    bit<64> timestamp;
    bit<64> buy_order_id;
    bit<64> sell_order_id;
    bit<32> token;
    bit<32> trade_price;
    bit<32> quantity;
}

header market_status_message_t {
    bit<64> timestamp;
    bit<48> instrument;
    bit<16> status;
    bit<16> session_indc;
}

header indicative_price_and_quantity_message_t {
    bit<64> timestamp;
    bit<32> token;
    bit<8> identifier;
    bit<32> indicative_price;
    bit<32> indicative_quantity;
}

header heartbeat_message_t {
    bit<32> last_sequence_no;
}

header tick_data_recovery_response_message_t {
    bit<8> request_status;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    stream_header_t stream_header;
    new_order_message_t new_order_message;
    order_modification_message_t order_modification_message;
    order_cancellation_message_t order_cancellation_message;
    trade_message_t trade_message;
    new_spread_order_message_t new_spread_order_message;
    spread_order_modification_message_t spread_order_modification_message;
    spread_order_cancellation_message_t spread_order_cancellation_message;
    spread_trade_message_t spread_trade_message;
    market_status_message_t market_status_message;
    indicative_price_and_quantity_message_t indicative_price_and_quantity_message;
    heartbeat_message_t heartbeat_message;
    tick_data_recovery_response_message_t tick_data_recovery_response_message;
}

parser NseixRecoveryTcpParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.stream_header);
        transition select(hdr.stream_header.message_type) {
            8w0x4e: parse_new_order_message;
            8w0x4d: parse_order_modification_message;
            8w0x58: parse_order_cancellation_message;
            8w0x54: parse_trade_message;
            8w0x47: parse_new_spread_order_message;
            8w0x48: parse_spread_order_modification_message;
            8w0x4a: parse_spread_order_cancellation_message;
            8w0x4b: parse_spread_trade_message;
            8w0x53: parse_market_status_message;
            8w0x50: parse_indicative_price_and_quantity_message;
            8w0x5a: parse_heartbeat_message;
            8w0x59: parse_tick_data_recovery_response_message;
            default: accept;
        }
    }

    state parse_new_order_message {
        packet.extract(hdr.new_order_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_modification_message {
        packet.extract(hdr.order_modification_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_cancellation_message {
        packet.extract(hdr.order_cancellation_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trade_message {
        packet.extract(hdr.trade_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_new_spread_order_message {
        packet.extract(hdr.new_spread_order_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_order_modification_message {
        packet.extract(hdr.spread_order_modification_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_order_cancellation_message {
        packet.extract(hdr.spread_order_cancellation_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_trade_message {
        packet.extract(hdr.spread_trade_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_market_status_message {
        packet.extract(hdr.market_status_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_indicative_price_and_quantity_message {
        packet.extract(hdr.indicative_price_and_quantity_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_heartbeat_message {
        packet.extract(hdr.heartbeat_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_tick_data_recovery_response_message {
        packet.extract(hdr.tick_data_recovery_response_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control NseixRecoveryTcpVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control NseixRecoveryTcpIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control NseixRecoveryTcpEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control NseixRecoveryTcpComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control NseixRecoveryTcpDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.stream_header);
        packet.emit(hdr.new_order_message);
        packet.emit(hdr.order_modification_message);
        packet.emit(hdr.order_cancellation_message);
        packet.emit(hdr.trade_message);
        packet.emit(hdr.new_spread_order_message);
        packet.emit(hdr.spread_order_modification_message);
        packet.emit(hdr.spread_order_cancellation_message);
        packet.emit(hdr.spread_trade_message);
        packet.emit(hdr.market_status_message);
        packet.emit(hdr.indicative_price_and_quantity_message);
        packet.emit(hdr.heartbeat_message);
        packet.emit(hdr.tick_data_recovery_response_message);
    }
}

V1Switch(
    NseixRecoveryTcpParser(),
    NseixRecoveryTcpVerifyChecksum(),
    NseixRecoveryTcpIngress(),
    NseixRecoveryTcpEgress(),
    NseixRecoveryTcpComputeChecksum(),
    NseixRecoveryTcpDeparser()
) main;
