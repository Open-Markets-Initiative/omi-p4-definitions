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

header retransmission_message_t {
    bit<64> sending_time;
    bit<64> request_timestamp;
    bit<64> next_seq_no;
    bit<32> count;
}

header terminate_message_t {
    bit<64> sending_time;
    bit<8> termination_code;
}

header session_reject_message_t {
    bit<64> sending_time;
    bit<64> cl_ord_id;
    bit<32> ref_tag_id;
    bit<8> session_reject_reason;
}

header establishment_ack_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<64> next_seq_no;
    bit<16> keep_alive_interval;
}

header establishment_reject_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<16> establishment_reject_code;
}

header change_password_ack_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<64> password;
}

header change_password_reject_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<16> rej_reason;
}

header business_message_reject_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<64> cl_ord_id;
    bit<32> msg_seq_num;
    bit<16> ord_rej_reason;
}

header execution_report_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<64> cl_ord_id;
    bit<64> effective_time;
    bit<64> order_id;
    bit<64> orig_order_id;
    bit<64> md_entry_id;
    bit<64> orig_cl_ord_id;
    bit<64> trd_match_id;
    bit<64> price;
    bit<64> order_qty;
    bit<64> max_floor;
    bit<64> cash_order_qty;
    bit<64> last_px;
    bit<64> last_qty;
    bit<64> leaves_qty;
    bit<64> cxl_qty;
    bit<64> pre_matched_cum_qty;
    bit<32> msg_seq_num;
    bit<8> ord_cancel_reason;
    bit<8> exec_type;
    bit<8> ord_status;
    bit<8> stipulation_value;
    bit<8> side;
    bit<8> ord_type;
    bit<8> max_price_levels;
    bit<8> time_in_force;
    bit<8> order_restriction;
    bit<8> trade_thru_time;
    bit<8> liquidity_type;
    bit<8> last_liquidity_ind;
    bit<96> account;
    bit<96> secondary_cl_ord_id;
    bit<96> client_code;
    bit<32> board;
    bit<96> symbol;
    bit<160> broker_ref;
    bit<8> compliance_id;
}

header order_mass_cancel_report_message_t {
    bit<64> sending_time;
    bit<64> time_stamp;
    bit<64> request_time;
    bit<64> cl_ord_id;
    bit<64> total_affected_orders;
    bit<32> msg_seq_num;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    sbe_header_t sbe_header;
    sequence_message_t sequence_message;
    retransmission_message_t retransmission_message;
    terminate_message_t terminate_message;
    session_reject_message_t session_reject_message;
    establishment_ack_message_t establishment_ack_message;
    establishment_reject_message_t establishment_reject_message;
    change_password_ack_message_t change_password_ack_message;
    change_password_reject_message_t change_password_reject_message;
    business_message_reject_message_t business_message_reject_message;
    execution_report_message_t execution_report_message;
    order_mass_cancel_report_message_t order_mass_cancel_report_message;
}

parser MoexAstsOrderentryServerParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.sbe_header);
        transition select(hdr.sbe_header.template_id) {
            16w0x100: parse_sequence_message;
            16w0x300: parse_retransmission_message;
            16w0x400: parse_terminate_message;
            16w0x500: parse_session_reject_message;
            16w0x700: parse_establishment_ack_message;
            16w0x800: parse_establishment_reject_message;
            16w0xa00: parse_change_password_ack_message;
            16w0xb00: parse_change_password_reject_message;
            16w0xc00: parse_business_message_reject_message;
            16w0x1100: parse_execution_report_message;
            16w0x1200: parse_order_mass_cancel_report_message;
            default: accept;
        }
    }

    state parse_sequence_message {
        packet.extract(hdr.sequence_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_retransmission_message {
        packet.extract(hdr.retransmission_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_terminate_message {
        packet.extract(hdr.terminate_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_session_reject_message {
        packet.extract(hdr.session_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_establishment_ack_message {
        packet.extract(hdr.establishment_ack_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_establishment_reject_message {
        packet.extract(hdr.establishment_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_change_password_ack_message {
        packet.extract(hdr.change_password_ack_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_change_password_reject_message {
        packet.extract(hdr.change_password_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_business_message_reject_message {
        packet.extract(hdr.business_message_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_message {
        packet.extract(hdr.execution_report_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_mass_cancel_report_message {
        packet.extract(hdr.order_mass_cancel_report_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control MoexAstsOrderentryServerVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsOrderentryServerIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control MoexAstsOrderentryServerEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control MoexAstsOrderentryServerComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsOrderentryServerDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.sbe_header);
        packet.emit(hdr.sequence_message);
        packet.emit(hdr.retransmission_message);
        packet.emit(hdr.terminate_message);
        packet.emit(hdr.session_reject_message);
        packet.emit(hdr.establishment_ack_message);
        packet.emit(hdr.establishment_reject_message);
        packet.emit(hdr.change_password_ack_message);
        packet.emit(hdr.change_password_reject_message);
        packet.emit(hdr.business_message_reject_message);
        packet.emit(hdr.execution_report_message);
        packet.emit(hdr.order_mass_cancel_report_message);
    }
}

V1Switch(
    MoexAstsOrderentryServerParser(),
    MoexAstsOrderentryServerVerifyChecksum(),
    MoexAstsOrderentryServerIngress(),
    MoexAstsOrderentryServerEgress(),
    MoexAstsOrderentryServerComputeChecksum(),
    MoexAstsOrderentryServerDeparser()
) main;
