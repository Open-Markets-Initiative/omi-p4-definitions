// P4_16 (v1model) definition for: Moex Asts InstrumentStatus Simba v1.13
// 
// Protocol:
//   Organization: Moscow Exchange
//   Protocol: SIMBA ASTS Instrument Status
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
    bit<16> block_length;
    bit<16> template_id;
    bit<16> schema_id;
    bit<16> version;
}

header security_status_message_t {
    bit<8> trading_session_id;
    bit<8> trading_session_sub_id;
    bit<32> board;
    bit<96> symbol;
    bit<64> low_limit_px;
    bit<64> high_limit_px;
    bit<8> sec_status;
}

header trading_session_status_message_t {
    bit<8> market_segment_id;
    bit<8> trad_ses_status;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    market_data_packet_header_t market_data_packet_header;
    security_status_message_t security_status_message;
    trading_session_status_message_t trading_session_status_message;
}

parser MoexAstsInstrumentstatusParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.market_data_packet_header);
        transition select(hdr.market_data_packet_header.template_id) {
            16w0x100: parse_heartbeat_message;
            16w0x900: parse_security_status_message;
            16w0xb00: parse_trading_session_status_message;
            default: accept;
        }
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_security_status_message {
        packet.extract(hdr.security_status_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trading_session_status_message {
        packet.extract(hdr.trading_session_status_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control MoexAstsInstrumentstatusVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsInstrumentstatusIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control MoexAstsInstrumentstatusEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control MoexAstsInstrumentstatusComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsInstrumentstatusDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.market_data_packet_header);
        packet.emit(hdr.security_status_message);
        packet.emit(hdr.trading_session_status_message);
    }
}

V1Switch(
    MoexAstsInstrumentstatusParser(),
    MoexAstsInstrumentstatusVerifyChecksum(),
    MoexAstsInstrumentstatusIngress(),
    MoexAstsInstrumentstatusEgress(),
    MoexAstsInstrumentstatusComputeChecksum(),
    MoexAstsInstrumentstatusDeparser()
) main;
