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

header gap_fill_request_message_t {
    bit<8> version;
    bit<8> request_type;
    bit<16> message_protocol_id;
    bit<32> channel_id;
    bit<32> session_id;
    bit<32> request_range_count;
}

header gap_fill_request_message_request_range_t {
    bit<64> first_message_sequence_number;
    bit<64> last_message_sequence_number;
}

struct metadata_t {
    bit<1> dispatched;
    bit<32> gap_fill_request_message_request_range_remaining;
}

struct headers_t {
    gap_fill_request_message_t gap_fill_request_message;
    gap_fill_request_message_request_range_t gap_fill_request_message_request_range[MAX_MESSAGES];
}

parser IexequitiesIextpgapfillRequestParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.gap_fill_request_message);
        meta.gap_fill_request_message_request_range_remaining = hdr.gap_fill_request_message.request_range_count;
        transition select(meta.gap_fill_request_message_request_range_remaining) {
            32w0: accept;
            default: parse_gap_fill_request_message_request_range;
        }
    }

    state parse_gap_fill_request_message_request_range {
        packet.extract(hdr.gap_fill_request_message_request_range.next);
        meta.gap_fill_request_message_request_range_remaining = meta.gap_fill_request_message_request_range_remaining - 1;
        transition select(meta.gap_fill_request_message_request_range_remaining) {
            32w0: accept;
            default: parse_gap_fill_request_message_request_range;
        }
    }

}

control IexequitiesIextpgapfillRequestVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IexequitiesIextpgapfillRequestIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        standard_metadata.egress_spec = FORWARD_PORT;
    }
}

control IexequitiesIextpgapfillRequestEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control IexequitiesIextpgapfillRequestComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IexequitiesIextpgapfillRequestDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.gap_fill_request_message);
        packet.emit(hdr.gap_fill_request_message_request_range);
    }
}

V1Switch(
    IexequitiesIextpgapfillRequestParser(),
    IexequitiesIextpgapfillRequestVerifyChecksum(),
    IexequitiesIextpgapfillRequestIngress(),
    IexequitiesIextpgapfillRequestEgress(),
    IexequitiesIextpgapfillRequestComputeChecksum(),
    IexequitiesIextpgapfillRequestDeparser()
) main;
