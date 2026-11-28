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

header server_message_header_t {
    bit<16> server_message_type;
}

header server_login_message_t {
    bit<16> result;
    bit<32> snum;
}

header server_close_connection_message_t {
    bit<16> result;
    bit<32> snum;
    bit<8> channel;
}

header server_channel_status_message_t {
    bit<16> result;
    bit<32> snum;
    bit<8> channel;
}

header server_transmission_message_t {
    bit<16> result;
    bit<32> snum;
    bit<8> state_;
    bit<32> lstpacksent;
}

header server_retransmission_message_t {
    bit<16> result;
    bit<32> snum;
    bit<8> state_;
    bit<32> rid;
    bit<32> rrangeb;
    bit<32> rrangee;
}

header server_authentication_challenge_message_t {
    bit<32> snum;
    bit<32> randnum;
}

header server_general_error_message_t {
    bit<32> snum;
    bit<8> errortype;
    bit<16> errorid;
}

header server_general_notification_message_t {
    bit<32> snum;
    bit<8> notiftype;
    bit<16> notifid;
    bit<32> retrid;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    server_message_header_t server_message_header;
    server_login_message_t server_login_message;
    server_close_connection_message_t server_close_connection_message;
    server_channel_status_message_t server_channel_status_message;
    server_transmission_message_t server_transmission_message;
    server_retransmission_message_t server_retransmission_message;
    server_authentication_challenge_message_t server_authentication_challenge_message;
    server_general_error_message_t server_general_error_message;
    server_general_notification_message_t server_general_notification_message;
}

parser AthexOasisControlchannelServerParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.server_message_header);
        transition select(hdr.server_message_header.server_message_type) {
            16w0x534c: parse_server_login_message;
            16w0x5343: parse_server_close_connection_message;
            16w0x5353: parse_server_channel_status_message;
            16w0x5354: parse_server_transmission_message;
            16w0x5352: parse_server_retransmission_message;
            16w0x4143: parse_server_authentication_challenge_message;
            16w0x4745: parse_server_general_error_message;
            16w0x474e: parse_server_general_notification_message;
            default: accept;
        }
    }

    state parse_server_login_message {
        packet.extract(hdr.server_login_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_close_connection_message {
        packet.extract(hdr.server_close_connection_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_channel_status_message {
        packet.extract(hdr.server_channel_status_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_transmission_message {
        packet.extract(hdr.server_transmission_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_retransmission_message {
        packet.extract(hdr.server_retransmission_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_authentication_challenge_message {
        packet.extract(hdr.server_authentication_challenge_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_general_error_message {
        packet.extract(hdr.server_general_error_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_general_notification_message {
        packet.extract(hdr.server_general_notification_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control AthexOasisControlchannelServerVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control AthexOasisControlchannelServerIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control AthexOasisControlchannelServerEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control AthexOasisControlchannelServerComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control AthexOasisControlchannelServerDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.server_message_header);
        packet.emit(hdr.server_login_message);
        packet.emit(hdr.server_close_connection_message);
        packet.emit(hdr.server_channel_status_message);
        packet.emit(hdr.server_transmission_message);
        packet.emit(hdr.server_retransmission_message);
        packet.emit(hdr.server_authentication_challenge_message);
        packet.emit(hdr.server_general_error_message);
        packet.emit(hdr.server_general_notification_message);
    }
}

V1Switch(
    AthexOasisControlchannelServerParser(),
    AthexOasisControlchannelServerVerifyChecksum(),
    AthexOasisControlchannelServerIngress(),
    AthexOasisControlchannelServerEgress(),
    AthexOasisControlchannelServerComputeChecksum(),
    AthexOasisControlchannelServerDeparser()
) main;
