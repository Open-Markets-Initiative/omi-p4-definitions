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

header client_packet_header_t {
    bit<16> length;
    bit<8> client_message_type;
}

header login_message_t {
    bit<48> user;
    bit<80> pass;
    bit<72> market_day_identifier;
    bit<8> feed_identifier;
    bit<160> login_sequence;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    client_packet_header_t client_packet_header;
    login_message_t login_message;
}

parser IntelligentcrossSnapshotClientParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.client_packet_header);
        transition select(hdr.client_packet_header.client_message_type) {
            8w0x4c: parse_login_message;
            default: accept;
        }
    }

    state parse_login_message {
        packet.extract(hdr.login_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control IntelligentcrossSnapshotClientVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IntelligentcrossSnapshotClientIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control IntelligentcrossSnapshotClientEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control IntelligentcrossSnapshotClientComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control IntelligentcrossSnapshotClientDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.client_packet_header);
        packet.emit(hdr.login_message);
    }
}

V1Switch(
    IntelligentcrossSnapshotClientParser(),
    IntelligentcrossSnapshotClientVerifyChecksum(),
    IntelligentcrossSnapshotClientIngress(),
    IntelligentcrossSnapshotClientEgress(),
    IntelligentcrossSnapshotClientComputeChecksum(),
    IntelligentcrossSnapshotClientDeparser()
) main;
