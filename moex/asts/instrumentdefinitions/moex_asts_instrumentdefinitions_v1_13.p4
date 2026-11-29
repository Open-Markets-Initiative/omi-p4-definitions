// P4_16 (v1model) definition for: Moex Asts InstrumentDefinitions Simba v1.13
// 
// Protocol:
//   Organization: Moscow Exchange
//   Protocol: SIMBA ASTS Instrument Definitions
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

header security_definition_message_t {
    bit<32> tot_num_reports;
    bit<32> board;
    bit<96> symbol;
    bit<8> trading_session_id;
    bit<8> trading_session_sub_id;
    bit<48> security_type;
    bit<32> round_lot;
    bit<16> lot_divider;
    bit<8> price_precision;
    bit<64> min_price_increment;
    bit<32> currency;
    bit<64> face_value;
    bit<32> settl_currency;
    bit<16> year;
    bit<8> month;
    bit<8> day;
    bit<16> year_2;
    bit<8> month_2;
    bit<8> day_2;
    bit<96> settl_type;
    bit<64> base_swap_px;
    bit<8> market_segment_id;
    bit<64> low_limit_px;
    bit<64> high_limit_px;
    bit<8> sec_status;
    bit<16> encoded_security_desc_length;
    bit<16> security_desc_length;
    bit<16> encoded_short_security_desc_length;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    market_data_packet_header_t market_data_packet_header;
    security_definition_message_t security_definition_message;
}

parser MoexAstsInstrumentdefinitionsParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.market_data_packet_header);
        transition select(hdr.market_data_packet_header.template_id) {
            16w0x100: parse_heartbeat_message;
            16w0x800: parse_security_definition_message;
            default: accept;
        }
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_security_definition_message {
        packet.extract(hdr.security_definition_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control MoexAstsInstrumentdefinitionsVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsInstrumentdefinitionsIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control MoexAstsInstrumentdefinitionsEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control MoexAstsInstrumentdefinitionsComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MoexAstsInstrumentdefinitionsDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.market_data_packet_header);
        packet.emit(hdr.security_definition_message);
    }
}

V1Switch(
    MoexAstsInstrumentdefinitionsParser(),
    MoexAstsInstrumentdefinitionsVerifyChecksum(),
    MoexAstsInstrumentdefinitionsIngress(),
    MoexAstsInstrumentdefinitionsEgress(),
    MoexAstsInstrumentdefinitionsComputeChecksum(),
    MoexAstsInstrumentdefinitionsDeparser()
) main;
