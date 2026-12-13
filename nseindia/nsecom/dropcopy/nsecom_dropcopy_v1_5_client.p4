// P4_16 (v1model) definition for: NseIndia NseCom DropCopy NnfDirect v1.5
// 
// Protocol:
//   Organization: National Stock Exchange of India Ltd
//   Protocol: Drop Copy
//   Encoding: Non-Neat Front End Direct Interface
//   Version: 1.5
//   Date: 6/1/2024
//   Specification: DC_COM_Normal_DROPCOPY_PROTOCOL_1.5.pdf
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

header packet_header_t {
    bit<16> packet_length;
    bit<32> packet_sequence_number;
}

header client_registration_packet_t {
    bit<128> registration_checksum;
    bit<16> transaction_code;
    bit<32> log_time;
    bit<16> alpha_char;
    bit<32> trader_id;
    bit<16> error_code;
    bit<64> header_timestamp;
    bit<64> time_stamp_1;
    bit<64> time_stamp_2;
    bit<16> message_length;
}

header signon_in_message_t {
    bit<32> user_id;
    bit<64> reserved_8;
    bit<64> password;
    bit<64> second_reserved_8;
    bit<304> reserved_38;
    bit<40> broker_id;
    bit<952> reserved_119;
    bit<128> reserved_16;
    bit<128> second_reserved_16;
    bit<128> third_reserved_16;
}

header dc_download_request_message_t {
    bit<64> sequence_number;
}

header client_session_packet_t {
    bit<128> checksum;
    bit<16> transaction_code;
    bit<32> log_time;
    bit<16> alpha_char;
    bit<32> trader_id;
    bit<16> error_code;
    bit<64> header_timestamp;
    bit<64> time_stamp_1;
    bit<64> time_stamp_2;
    bit<16> message_length;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    packet_header_t packet_header;
    client_registration_packet_t client_registration_packet;
    signon_in_message_t signon_in_message;
    dc_download_request_message_t dc_download_request_message;
    client_session_packet_t client_session_packet;
}

parser NsecomDropcopyClientParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.packet_header);
        transition select(packet.lookahead<bit<144>>()[15:0]) {
            16w23008: parse_client_registration_packet;
            default: parse_client_session_packet;
        }
    }

    state parse_client_registration_packet {
        packet.extract(hdr.client_registration_packet);
        meta.dispatched = 1;
        transition select(hdr.client_registration_packet.transaction_code) {
            16w2300: parse_signon_in_message;
            16w23506: parse_heartbeat_message;
            16w8000: parse_dc_download_request_message;
            default: accept;
        }
    }

    state parse_signon_in_message {
        packet.extract(hdr.signon_in_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_dc_download_request_message {
        packet.extract(hdr.dc_download_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_client_session_packet {
        packet.extract(hdr.client_session_packet);
        transition select(hdr.client_session_packet.transaction_code) {
            16w2300: parse_signon_in_message;
            16w23506: parse_heartbeat_message;
            16w8000: parse_dc_download_request_message;
            default: accept;
        }
    }

}

control NsecomDropcopyClientVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control NsecomDropcopyClientIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control NsecomDropcopyClientEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control NsecomDropcopyClientComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control NsecomDropcopyClientDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.packet_header);
        packet.emit(hdr.client_registration_packet);
        packet.emit(hdr.signon_in_message);
        packet.emit(hdr.dc_download_request_message);
        packet.emit(hdr.client_session_packet);
    }
}

V1Switch(
    NsecomDropcopyClientParser(),
    NsecomDropcopyClientVerifyChecksum(),
    NsecomDropcopyClientIngress(),
    NsecomDropcopyClientEgress(),
    NsecomDropcopyClientComputeChecksum(),
    NsecomDropcopyClientDeparser()
) main;
