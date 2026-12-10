// P4_16 (v1model) definition for: Iex IexEquities IexTpGapFill Tcp v1.26
// 
// Protocol:
//   Organization: Investors Exchange
//   Protocol: IexTp Gap Fill
//   Encoding: Transmission Control Protocol
//   Version: 1.26
//   Date: 6/2/2026
//   Specification: IEX Transport Specification v1.26.pdf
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

header iextp_header_t {
    bit<8> version;
    bit<8> reserved;
    bit<16> message_protocol_id;
    bit<32> channel_id;
    bit<32> session_id;
    bit<16> payload_length;
    bit<16> message_count;
    bit<64> stream_offset;
    bit<64> first_message_sequence_number;
    bit<64> send_time;
}

header message_t {
    bit<16> message_length;
    bit<8> message_type;
}

header message_message_data_t {
    varbit<2048> message_data;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    iextp_header_t iextp_header;
    message_t message[MAX_MESSAGES];
    message_message_data_t message_message_data;
}

parser IexequitiesIextpgapfillUdpParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.iextp_header);
        transition select(hdr.iextp_header.message_count) {
            16w0x0: parse_heartbeat;
            default: parse_message;
        }
    }

    state parse_heartbeat {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_message {
        packet.extract(hdr.message.next);
        packet.extract(hdr.message_message_data, (bit<32>)hdr.message.last.message_length * 8);
        transition parse_message;
    }

}

control IexequitiesIextpgapfillUdpVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IexequitiesIextpgapfillUdpIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control IexequitiesIextpgapfillUdpEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control IexequitiesIextpgapfillUdpComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IexequitiesIextpgapfillUdpDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.iextp_header);
        packet.emit(hdr.message);
        packet.emit(hdr.message_message_data);
    }
}

V1Switch(
    IexequitiesIextpgapfillUdpParser(),
    IexequitiesIextpgapfillUdpVerifyChecksum(),
    IexequitiesIextpgapfillUdpIngress(),
    IexequitiesIextpgapfillUdpEgress(),
    IexequitiesIextpgapfillUdpComputeChecksum(),
    IexequitiesIextpgapfillUdpDeparser()
) main;
