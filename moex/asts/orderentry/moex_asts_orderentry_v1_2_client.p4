// P4_16 (v1model) definition for: Moex Asts OrderEntry Twime v1.2
// 
// Protocol:
//   Organization: Moscow Exchange
//   Protocol: TWIME ASTS Order Entry
//   Encoding: TWIME
//   Version: 1.2
//   Date: 01/22/2024
//   Specification: asts_twime_eng_v1.2.pdf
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

header sbe_header_t {
    bit<16> block_length;
    bit<16> template_id;
    bit<16> schema_id;
    bit<16> version;
}

header sequence_message_t {
    bit<64> sending_time;
    bit<64> next_seq_no_optional;
}

header retransmit_request_message_t {
    bit<64> sending_time;
    bit<64> begin_seq_no;
    bit<32> count;
}

header terminate_message_t {
    bit<64> sending_time;
    bit<8> termination_code;
}

header establish_message_t {
    bit<64> sending_time;
    bit<16> keep_alive_interval;
    bit<96> username;
    bit<64> password;
}

header change_password_message_t {
    bit<64> sending_time;
    bit<64> password;
    bit<64> new_password;
}

header new_order_single_message_t {
    bit<64> sending_time;
    bit<64> cl_ord_id;
    bit<64> effective_time;
    bit<64> price;
    bit<64> order_qty;
    bit<64> max_floor;
    bit<64> cash_order_qty;
    bit<8> side;
    bit<8> ord_type;
    bit<8> max_price_levels;
    bit<8> time_in_force_optional;
    bit<8> order_restriction_optional;
    bit<8> trade_thru_time;
    bit<8> liquidity_type;
    bit<96> account;
    bit<96> secondary_cl_ord_id;
    bit<96> client_code;
    bit<32> board;
    bit<96> symbol;
    bit<160> broker_ref;
    bit<8> compliance_id;
}

header order_cancel_request_message_t {
    bit<64> sending_time;
    bit<64> cl_ord_id;
    bit<64> orig_cl_ord_id;
    bit<64> order_id;
}

header order_mass_cancel_request_message_t {
    bit<64> sending_time;
    bit<64> cl_ord_id;
    bit<8> side_optional;
    bit<96> account;
    bit<96> secondary_cl_ord_id;
    bit<96> client_code;
    bit<32> board;
    bit<96> symbol;
}

header order_replace_request_message_t {
    bit<64> sending_time;
    bit<64> cl_ord_id;
    bit<64> order_id;
    bit<64> orig_cl_ord_id;
    bit<64> price;
    bit<64> order_qty;
    bit<8> side;
    bit<96> account;
    bit<96> secondary_cl_ord_id;
    bit<96> client_code;
    bit<32> board;
    bit<96> symbol;
    bit<160> broker_ref;
    bit<8> compliance_id;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    sbe_header_t sbe_header;
    sequence_message_t sequence_message;
    retransmit_request_message_t retransmit_request_message;
    terminate_message_t terminate_message;
    establish_message_t establish_message;
    change_password_message_t change_password_message;
    new_order_single_message_t new_order_single_message;
    order_cancel_request_message_t order_cancel_request_message;
    order_mass_cancel_request_message_t order_mass_cancel_request_message;
    order_replace_request_message_t order_replace_request_message;
}

parser MoexAstsOrderentryClientParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.sbe_header);
        transition select(hdr.sbe_header.template_id) {
            16w0x100: parse_sequence_message;
            16w0x200: parse_retransmit_request_message;
            16w0x400: parse_terminate_message;
            16w0x600: parse_establish_message;
            16w0x900: parse_change_password_message;
            16w0xd00: parse_new_order_single_message;
            16w0xe00: parse_order_cancel_request_message;
            16w0xf00: parse_order_mass_cancel_request_message;
            16w0x1000: parse_order_replace_request_message;
            default: accept;
        }
    }

    state parse_sequence_message {
        packet.extract(hdr.sequence_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_retransmit_request_message {
        packet.extract(hdr.retransmit_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_terminate_message {
        packet.extract(hdr.terminate_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_establish_message {
        packet.extract(hdr.establish_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_change_password_message {
        packet.extract(hdr.change_password_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_new_order_single_message {
        packet.extract(hdr.new_order_single_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_cancel_request_message {
        packet.extract(hdr.order_cancel_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_mass_cancel_request_message {
        packet.extract(hdr.order_mass_cancel_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_replace_request_message {
        packet.extract(hdr.order_replace_request_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control MoexAstsOrderentryClientVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsOrderentryClientIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control MoexAstsOrderentryClientEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control MoexAstsOrderentryClientComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsOrderentryClientDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.sbe_header);
        packet.emit(hdr.sequence_message);
        packet.emit(hdr.retransmit_request_message);
        packet.emit(hdr.terminate_message);
        packet.emit(hdr.establish_message);
        packet.emit(hdr.change_password_message);
        packet.emit(hdr.new_order_single_message);
        packet.emit(hdr.order_cancel_request_message);
        packet.emit(hdr.order_mass_cancel_request_message);
        packet.emit(hdr.order_replace_request_message);
    }
}

V1Switch(
    MoexAstsOrderentryClientParser(),
    MoexAstsOrderentryClientVerifyChecksum(),
    MoexAstsOrderentryClientIngress(),
    MoexAstsOrderentryClientEgress(),
    MoexAstsOrderentryClientComputeChecksum(),
    MoexAstsOrderentryClientDeparser()
) main;
