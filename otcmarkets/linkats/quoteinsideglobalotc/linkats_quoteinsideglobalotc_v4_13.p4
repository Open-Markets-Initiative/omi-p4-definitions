// P4_16 (v1model) definition for: OtcMarkets LinkAts QuoteInsideGlobalOtc Link v4.13
// 
// Protocol:
//   Organization: OTC Markets Group
//   Protocol: 
//   Encoding: Otc Link
//   Version: 4.13
//   Date: 9/22/2026
//   Specification: OTC Markets Multicast Data Feeds v4.13.pdf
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
    bit<16> packet_size;
    bit<32> seq_num;
    bit<1> test;
    bit<1> replay;
    bit<4> reserved_4;
    bit<1> seq_num_reset;
    bit<1> heartbeat;
    bit<8> message_count;
    bit<32> packet_milli;
}

header message_t {
    bit<16> message_size;
    bit<8> message_type;
}

header start_of_spin_message_t {
    bit<32> channel_seq_num;
    bit<8> spin_type;
    bit<64> spin_start_time_milli;
    bit<32> spin_last_seq_num;
}

header end_of_spin_message_t {
    bit<32> channel_seq_num;
    bit<8> spin_type;
    bit<32> spin_msg_ct;
    bit<64> spin_end_time_milli;
    bit<32> spin_last_seq_num;
}

header market_open_message_t {
    bit<32> channel_seq_num;
    bit<64> market_open;
    bit<64> market_close;
}

header market_close_message_t {
    bit<32> channel_seq_num;
    bit<64> market_close_time_milli;
    bit<32> market_msg_ct;
}

header security_message_t {
    bit<32> channel_seq_num;
    bit<80> symbol;
    bit<64> last_update_milli;
    bit<8> security_action;
    bit<8> asset_class;
    bit<32> security_id;
    bit<1> saturation_eligible;
    bit<1> otc_link_messaging_disabled;
    bit<1> otc_link_ecn_eligible;
    bit<1> multiplier_flag;
    bit<1> unsolicited_only;
    bit<1> qualified_institutional_buyers_only;
    bit<1> caveat_emptor_warning;
    bit<1> proprietary_quote_eligible;
    bit<8> tier;
    bit<8> reporting_status;
    bit<8> security_status;
}

header inside_message_t {
    bit<32> channel_seq_num;
    bit<32> inside_id;
    bit<8> inside_action;
    bit<1> bid_size_overflow;
    bit<1> bid_priced;
    bit<1> second_reserved_1;
    bit<1> ask_size_overflow;
    bit<1> ask_priced;
    bit<1> reserved_1;
    bit<1> state_;
    bit<1> update_side;
    bit<32> security_id;
    bit<64> ask_price;
    bit<32> ask_size_unsigned_integer_4;
    bit<64> ask_time_milli;
    bit<64> bid_price;
    bit<32> bid_size_unsigned_integer_4;
    bit<64> bid_time_milli;
    bit<8> ask_num_priced_mp;
    bit<8> bid_num_priced_mp;
}

header inside_update_message_t {
    bit<32> channel_seq_num;
    bit<32> inside_id;
    bit<1> bid_size_overflow;
    bit<1> bid_priced;
    bit<1> second_reserved_1;
    bit<1> ask_size_overflow;
    bit<1> ask_priced;
    bit<1> reserved_1;
    bit<1> state_;
    bit<1> update_side;
    bit<64> price;
    bit<32> size_unsigned_integer_4;
    bit<64> inside_time_milli;
    bit<8> num_priced_mp;
}

header fractional_inside_message_t {
    bit<32> channel_seq_num;
    bit<32> inside_id;
    bit<8> inside_action;
    bit<1> bid_size_overflow;
    bit<1> bid_priced;
    bit<1> second_reserved_1;
    bit<1> ask_size_overflow;
    bit<1> ask_priced;
    bit<1> reserved_1;
    bit<1> state_;
    bit<1> update_side;
    bit<32> security_id;
    bit<64> fractional_ask_price;
    bit<64> ask_size_unsigned_integer_8;
    bit<64> ask_time_milli;
    bit<64> fractional_bid_price;
    bit<64> bid_size_unsigned_integer_8;
    bit<64> bid_time_milli;
    bit<8> ask_num_priced_mp;
    bit<8> bid_num_priced_mp;
}

header fractional_inside_update_message_t {
    bit<32> channel_seq_num;
    bit<32> inside_id;
    bit<1> bid_size_overflow;
    bit<1> bid_priced;
    bit<1> second_reserved_1;
    bit<1> ask_size_overflow;
    bit<1> ask_priced;
    bit<1> reserved_1;
    bit<1> state_;
    bit<1> update_side;
    bit<64> fractional_price;
    bit<64> size_unsigned_integer_8;
    bit<64> inside_time_milli;
    bit<8> num_priced_mp;
}

header fractional_security_message_t {
    bit<32> channel_seq_num;
    bit<80> symbol;
    bit<64> last_update_milli;
    bit<8> security_action;
    bit<8> asset_class;
    bit<32> security_id;
    bit<1> saturation_eligible;
    bit<1> otc_link_messaging_disabled;
    bit<1> otc_link_ecn_eligible;
    bit<1> multiplier_flag;
    bit<1> unsolicited_only;
    bit<1> qualified_institutional_buyers_only;
    bit<1> caveat_emptor_warning;
    bit<1> proprietary_quote_eligible;
    bit<8> tier;
    bit<8> reporting_status;
    bit<8> security_status;
    bit<32> min_notional_value;
    bit<32> min_quote_size;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    packet_header_t packet_header;
    message_t message[MAX_MESSAGES];
    start_of_spin_message_t start_of_spin_message[MAX_MESSAGES];
    end_of_spin_message_t end_of_spin_message[MAX_MESSAGES];
    market_open_message_t market_open_message[MAX_MESSAGES];
    market_close_message_t market_close_message[MAX_MESSAGES];
    security_message_t security_message[MAX_MESSAGES];
    inside_message_t inside_message[MAX_MESSAGES];
    inside_update_message_t inside_update_message[MAX_MESSAGES];
    fractional_inside_message_t fractional_inside_message[MAX_MESSAGES];
    fractional_inside_update_message_t fractional_inside_update_message[MAX_MESSAGES];
    fractional_security_message_t fractional_security_message[MAX_MESSAGES];
}

parser LinkatsQuoteinsideglobalotcParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.packet_header);
        transition select(hdr.packet_header.heartbeat) {
            1w1: parse_heartbeat_packet;
            default: parse_message;
        }
    }

    state parse_heartbeat_packet {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_message {
        packet.extract(hdr.message.next);
        transition select(hdr.message.last.message_type) {
            8w11: parse_start_of_spin_message;
            8w12: parse_end_of_spin_message;
            8w13: parse_market_open_message;
            8w14: parse_market_close_message;
            8w9: parse_security_message;
            8w3: parse_inside_message;
            8w4: parse_inside_update_message;
            8w21: parse_fractional_inside_message;
            8w22: parse_fractional_inside_update_message;
            8w23: parse_fractional_security_message;
            default: accept;
        }
    }

    state parse_start_of_spin_message {
        packet.extract(hdr.start_of_spin_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_end_of_spin_message {
        packet.extract(hdr.end_of_spin_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_market_open_message {
        packet.extract(hdr.market_open_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_market_close_message {
        packet.extract(hdr.market_close_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_security_message {
        packet.extract(hdr.security_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_inside_message {
        packet.extract(hdr.inside_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_inside_update_message {
        packet.extract(hdr.inside_update_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_fractional_inside_message {
        packet.extract(hdr.fractional_inside_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_fractional_inside_update_message {
        packet.extract(hdr.fractional_inside_update_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_fractional_security_message {
        packet.extract(hdr.fractional_security_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

}

control LinkatsQuoteinsideglobalotcVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control LinkatsQuoteinsideglobalotcIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control LinkatsQuoteinsideglobalotcEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control LinkatsQuoteinsideglobalotcComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control LinkatsQuoteinsideglobalotcDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.packet_header);
        packet.emit(hdr.message);
        packet.emit(hdr.start_of_spin_message);
        packet.emit(hdr.end_of_spin_message);
        packet.emit(hdr.market_open_message);
        packet.emit(hdr.market_close_message);
        packet.emit(hdr.security_message);
        packet.emit(hdr.inside_message);
        packet.emit(hdr.inside_update_message);
        packet.emit(hdr.fractional_inside_message);
        packet.emit(hdr.fractional_inside_update_message);
        packet.emit(hdr.fractional_security_message);
    }
}

V1Switch(
    LinkatsQuoteinsideglobalotcParser(),
    LinkatsQuoteinsideglobalotcVerifyChecksum(),
    LinkatsQuoteinsideglobalotcIngress(),
    LinkatsQuoteinsideglobalotcEgress(),
    LinkatsQuoteinsideglobalotcComputeChecksum(),
    LinkatsQuoteinsideglobalotcDeparser()
) main;
