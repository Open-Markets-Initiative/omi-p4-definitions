// P4_16 (v1model) definition for: Imperative Rerequest Aspen v1.08
// 
// Protocol:
//   Organization: Imperative Execution
//   Protocol: Intelligent Cross Udp Rerequest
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

header rerequest_packet_t {
    bit<72> market_day_identifier;
    bit<8> feed_identifier;
    bit<64> sequence;
    bit<16> count;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    rerequest_packet_t rerequest_packet;
}

parser IntelligentcrossRerequestParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.rerequest_packet);
        transition accept;
    }

}

control IntelligentcrossRerequestVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IntelligentcrossRerequestIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        standard_metadata.egress_spec = FORWARD_PORT;
    }
}

control IntelligentcrossRerequestEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control IntelligentcrossRerequestComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IntelligentcrossRerequestDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.rerequest_packet);
    }
}

V1Switch(
    IntelligentcrossRerequestParser(),
    IntelligentcrossRerequestVerifyChecksum(),
    IntelligentcrossRerequestIngress(),
    IntelligentcrossRerequestEgress(),
    IntelligentcrossRerequestComputeChecksum(),
    IntelligentcrossRerequestDeparser()
) main;
