// P4_16 (v1model) definition for: Athex Oasis ControlChannel Iocp v5.1
// 
// Protocol:
//   Organization: Athens Exchange Group
//   Protocol: Iocp Control Channel
//   Encoding: Internet Oriented Communication Portal
//   Version: 5.1
//   Date: 7/1/2018
//   Specification: OASIS IDS Interface Technical Specification-IOCP v5.1.pdf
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

header client_message_header_t {
    bit<16> client_message_type;
}

header client_login_message_t {
    bit<32> snum;
    bit<168> usernamehash;
    bit<168> userpasswordhash;
    bit<32> randomnum;
}

header client_close_connection_message_t {
    bit<32> snum;
    bit<8> channel;
}

header client_channel_status_message_t {
    bit<32> snum;
    bit<8> channel;
}

header client_transmission_message_t {
    bit<32> snum;
    bit<8> state_;
    bit<8> dtype;
    bit<32> lstpacksent;
}

header client_retransmission_message_t {
    bit<32> snum;
    bit<8> state_;
    bit<32> rid;
    bit<8> itype;
    bit<8> rcateg;
    bit<32> rrangeb;
    bit<32> rrangee;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    client_message_header_t client_message_header;
    client_login_message_t client_login_message;
    client_close_connection_message_t client_close_connection_message;
    client_channel_status_message_t client_channel_status_message;
    client_transmission_message_t client_transmission_message;
    client_retransmission_message_t client_retransmission_message;
}

parser AthexOasisControlchannelClientParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.client_message_header);
        transition select(hdr.client_message_header.client_message_type) {
            16w0x434c: parse_client_login_message;
            16w0x4343: parse_client_close_connection_message;
            16w0x4353: parse_client_channel_status_message;
            16w0x4354: parse_client_transmission_message;
            16w0x4352: parse_client_retransmission_message;
            default: accept;
        }
    }

    state parse_client_login_message {
        packet.extract(hdr.client_login_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_client_close_connection_message {
        packet.extract(hdr.client_close_connection_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_client_channel_status_message {
        packet.extract(hdr.client_channel_status_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_client_transmission_message {
        packet.extract(hdr.client_transmission_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_client_retransmission_message {
        packet.extract(hdr.client_retransmission_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control AthexOasisControlchannelClientVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control AthexOasisControlchannelClientIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control AthexOasisControlchannelClientEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control AthexOasisControlchannelClientComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control AthexOasisControlchannelClientDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.client_message_header);
        packet.emit(hdr.client_login_message);
        packet.emit(hdr.client_close_connection_message);
        packet.emit(hdr.client_channel_status_message);
        packet.emit(hdr.client_transmission_message);
        packet.emit(hdr.client_retransmission_message);
    }
}

V1Switch(
    AthexOasisControlchannelClientParser(),
    AthexOasisControlchannelClientVerifyChecksum(),
    AthexOasisControlchannelClientIngress(),
    AthexOasisControlchannelClientEgress(),
    AthexOasisControlchannelClientComputeChecksum(),
    AthexOasisControlchannelClientDeparser()
) main;
