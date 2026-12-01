// P4_16 (v1model) definition for: OtcMarkets LinkAts Multicast Link v4.13
// 
// Protocol:
//   Organization: OTC Markets Group
//   Protocol: OTC Markets Multicast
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

header quote_message_t {
    bit<32> channel_seq_num;
    bit<32> quote_id;
    bit<8> quote_action;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<32> security_id;
    bit<32> mpid;
    bit<64> ask_price;
    bit<32> ask_size_unsigned_integer_4;
    bit<8> ask_qap;
    bit<64> ask_time_milli;
    bit<64> bid_price;
    bit<32> bid_size_unsigned_integer_4;
    bit<8> bid_qap;
    bit<64> bid_time_milli;
    bit<16> quote_reference_id;
    bit<3> reserved_3;
    bit<1> accepts_fractional_trade_messages_flag;
    bit<1> nms_conditional_quote;
    bit<1> offer_auto_ex;
    bit<1> bid_auto_ex;
    bit<1> quote_saturated;
}

header quote_update_message_t {
    bit<32> channel_seq_num;
    bit<32> quote_id;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<64> price;
    bit<32> size_unsigned_integer_4;
    bit<8> qap;
    bit<64> quote_time_milli;
    bit<16> quote_reference_id;
    bit<3> reserved_3;
    bit<1> accepts_fractional_trade_messages_flag;
    bit<1> nms_conditional_quote;
    bit<1> offer_auto_ex;
    bit<1> bid_auto_ex;
    bit<1> quote_saturated;
}

header inside_message_t {
    bit<32> channel_seq_num;
    bit<32> inside_id;
    bit<8> inside_action;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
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
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<64> price;
    bit<32> size_unsigned_integer_4;
    bit<64> inside_time_milli;
    bit<8> num_priced_mp;
}

header reference_price_message_t {
    bit<32> channel_seq_num;
    bit<32> reference_price_id;
    bit<8> reference_price_action;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<32> security_id;
    bit<64> ask_price;
    bit<32> ask_size_unsigned_integer_4;
    bit<64> ask_time_milli;
    bit<64> bid_price;
    bit<32> bid_size_unsigned_integer_4;
    bit<64> bid_time_milli;
}

header reference_price_update_message_t {
    bit<32> channel_seq_num;
    bit<32> reference_price_id;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<64> price;
    bit<32> size_unsigned_integer_4;
    bit<64> time_milli;
}

header extended_security_message_t {
    bit<32> channel_seq_num;
    bit<80> symbol;
    bit<64> last_update_milli;
    bit<8> security_action;
    bit<32> otc_issuer_id;
    bit<200> security_desc;
    bit<200> short_name;
    bit<8> asset_class;
    bit<40> security_type;
    bit<24> primary_market;
    bit<32> security_id;
    bit<2> reserved_2;
    bit<1> tokenized_security_orf_reportable;
    bit<1> tokenized_security;
    bit<1> trades_in_fractions;
    bit<1> callable;
    bit<1> trading_flat;
    bit<1> investment_grade;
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
    bit<8> disclosure_status;
    bit<8> security_status;
    bit<64> par_value;
    bit<64> coupon;
    bit<64> maturity_date_milli;
    bit<64> callable_date_milli;
    bit<64> adr_ratio;
    bit<120> adr_level;
    bit<8> security_detail_size;
    bit<8> issuer_size;
    bit<72> cusip;
}

header extended_security_no_cusip_message_t {
    bit<32> channel_seq_num;
    bit<80> symbol;
    bit<64> last_update_milli;
    bit<8> security_action;
    bit<32> otc_issuer_id;
    bit<200> security_desc;
    bit<200> short_name;
    bit<8> asset_class;
    bit<40> security_type;
    bit<24> primary_market;
    bit<32> security_id;
    bit<2> reserved_2;
    bit<1> tokenized_security_orf_reportable;
    bit<1> tokenized_security;
    bit<1> trades_in_fractions;
    bit<1> callable;
    bit<1> trading_flat;
    bit<1> investment_grade;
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
    bit<8> disclosure_status;
    bit<8> security_status;
    bit<64> par_value;
    bit<64> coupon;
    bit<64> maturity_date_milli;
    bit<64> callable_date_milli;
    bit<64> adr_ratio;
    bit<120> adr_level;
    bit<8> security_detail_size;
    bit<8> issuer_size;
}

header trade_message_t {
    bit<32> channel_seq_num;
    bit<32> trade_id_unsigned_integer_4;
    bit<8> trade_action;
    bit<8> trade_flags;
    bit<32> security_id;
    bit<7> reserved_7;
    bit<1> irregular;
    bit<24> venue;
    bit<40> deprecated_utf_85;
    bit<64> trade_price;
    bit<32> trade_size_unsigned_integer_4;
    bit<64> trade_time_milli;
}

header extended_trade_message_t {
    bit<32> channel_seq_num;
    bit<64> trade_id_unsigned_integer_8;
    bit<8> trade_action;
    bit<8> trade_flags;
    bit<32> security_id;
    bit<7> reserved_7;
    bit<1> irregular;
    bit<24> venue;
    bit<40> deprecated_utf_85;
    bit<64> extended_trade_price;
    bit<64> trade_size_unsigned_integer_8;
    bit<64> trade_time_milli;
}

header fractional_quote_message_t {
    bit<32> channel_seq_num;
    bit<32> quote_id;
    bit<8> quote_action;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<32> security_id;
    bit<32> mpid;
    bit<64> fractional_ask_price;
    bit<64> ask_size_unsigned_integer_8;
    bit<8> ask_qap;
    bit<64> ask_time_milli;
    bit<64> fractional_bid_price;
    bit<64> bid_size_unsigned_integer_8;
    bit<8> bid_qap;
    bit<64> bid_time_milli;
    bit<16> quote_reference_id;
    bit<3> reserved_3;
    bit<1> accepts_fractional_trade_messages_flag;
    bit<1> nms_conditional_quote;
    bit<1> offer_auto_ex;
    bit<1> bid_auto_ex;
    bit<1> quote_saturated;
}

header fractional_quote_update_message_t {
    bit<32> channel_seq_num;
    bit<32> quote_id;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
    bit<1> state_;
    bit<1> update_side;
    bit<64> fractional_price;
    bit<64> size_unsigned_integer_8;
    bit<8> qap;
    bit<64> quote_time_milli;
    bit<16> quote_reference_id;
    bit<3> reserved_3;
    bit<1> accepts_fractional_trade_messages_flag;
    bit<1> nms_conditional_quote;
    bit<1> offer_auto_ex;
    bit<1> bid_auto_ex;
    bit<1> quote_saturated;
}

header fractional_inside_message_t {
    bit<32> channel_seq_num;
    bit<32> inside_id;
    bit<8> inside_action;
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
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
    bit<1> bid_ask_wanted;
    bit<1> bid_priced;
    bit<1> bid_unsolicited;
    bit<1> ask_bid_wanted;
    bit<1> ask_priced;
    bit<1> ask_unsolicited;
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

header fractional_extended_security_message_t {
    bit<32> channel_seq_num;
    bit<80> symbol;
    bit<64> last_update_milli;
    bit<8> security_action;
    bit<32> otc_issuer_id;
    bit<200> security_desc;
    bit<200> short_name;
    bit<8> asset_class;
    bit<40> security_type;
    bit<24> primary_market;
    bit<32> security_id;
    bit<2> reserved_2;
    bit<1> tokenized_security_orf_reportable;
    bit<1> tokenized_security;
    bit<1> trades_in_fractions;
    bit<1> callable;
    bit<1> trading_flat;
    bit<1> investment_grade;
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
    bit<8> disclosure_status;
    bit<8> security_status;
    bit<64> par_value;
    bit<64> coupon;
    bit<64> maturity_date_milli;
    bit<64> callable_date_milli;
    bit<64> adr_ratio;
    bit<120> adr_level;
    bit<8> security_detail_size;
    bit<8> issuer_size;
    bit<72> cusip;
    bit<32> min_notional_value;
    bit<32> min_quote_size;
}

header fractional_extended_security_no_cusip_message_t {
    bit<32> channel_seq_num;
    bit<80> symbol;
    bit<64> last_update_milli;
    bit<8> security_action;
    bit<32> otc_issuer_id;
    bit<200> security_desc;
    bit<200> short_name;
    bit<8> asset_class;
    bit<40> security_type;
    bit<24> primary_market;
    bit<32> security_id;
    bit<2> reserved_2;
    bit<1> tokenized_security_orf_reportable;
    bit<1> tokenized_security;
    bit<1> trades_in_fractions;
    bit<1> callable;
    bit<1> trading_flat;
    bit<1> investment_grade;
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
    bit<8> disclosure_status;
    bit<8> security_status;
    bit<64> par_value;
    bit<64> coupon;
    bit<64> maturity_date_milli;
    bit<64> callable_date_milli;
    bit<64> adr_ratio;
    bit<120> adr_level;
    bit<8> security_detail_size;
    bit<8> issuer_size;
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
    quote_message_t quote_message[MAX_MESSAGES];
    quote_update_message_t quote_update_message[MAX_MESSAGES];
    inside_message_t inside_message[MAX_MESSAGES];
    inside_update_message_t inside_update_message[MAX_MESSAGES];
    reference_price_message_t reference_price_message[MAX_MESSAGES];
    reference_price_update_message_t reference_price_update_message[MAX_MESSAGES];
    extended_security_message_t extended_security_message[MAX_MESSAGES];
    extended_security_no_cusip_message_t extended_security_no_cusip_message[MAX_MESSAGES];
    trade_message_t trade_message[MAX_MESSAGES];
    extended_trade_message_t extended_trade_message[MAX_MESSAGES];
    fractional_quote_message_t fractional_quote_message[MAX_MESSAGES];
    fractional_quote_update_message_t fractional_quote_update_message[MAX_MESSAGES];
    fractional_inside_message_t fractional_inside_message[MAX_MESSAGES];
    fractional_inside_update_message_t fractional_inside_update_message[MAX_MESSAGES];
    fractional_security_message_t fractional_security_message[MAX_MESSAGES];
    fractional_extended_security_message_t fractional_extended_security_message[MAX_MESSAGES];
    fractional_extended_security_no_cusip_message_t fractional_extended_security_no_cusip_message[MAX_MESSAGES];
}

parser LinkatsMulticastParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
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
            8w1: parse_quote_message;
            8w2: parse_quote_update_message;
            8w3: parse_inside_message;
            8w4: parse_inside_update_message;
            8w7: parse_reference_price_message;
            8w8: parse_reference_price_update_message;
            8w15: parse_extended_security_message;
            8w16: parse_extended_security_no_cusip_message;
            8w17: parse_trade_message;
            8w18: parse_extended_trade_message;
            8w19: parse_fractional_quote_message;
            8w20: parse_fractional_quote_update_message;
            8w21: parse_fractional_inside_message;
            8w22: parse_fractional_inside_update_message;
            8w23: parse_fractional_security_message;
            8w24: parse_fractional_extended_security_message;
            8w25: parse_fractional_extended_security_no_cusip_message;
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

    state parse_quote_message {
        packet.extract(hdr.quote_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_quote_update_message {
        packet.extract(hdr.quote_update_message.next);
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

    state parse_reference_price_message {
        packet.extract(hdr.reference_price_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_reference_price_update_message {
        packet.extract(hdr.reference_price_update_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_extended_security_message {
        packet.extract(hdr.extended_security_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_extended_security_no_cusip_message {
        packet.extract(hdr.extended_security_no_cusip_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_trade_message {
        packet.extract(hdr.trade_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_extended_trade_message {
        packet.extract(hdr.extended_trade_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_fractional_quote_message {
        packet.extract(hdr.fractional_quote_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_fractional_quote_update_message {
        packet.extract(hdr.fractional_quote_update_message.next);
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

    state parse_fractional_extended_security_message {
        packet.extract(hdr.fractional_extended_security_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

    state parse_fractional_extended_security_no_cusip_message {
        packet.extract(hdr.fractional_extended_security_no_cusip_message.next);
        meta.dispatched = 1;
        transition parse_message;
    }

}

control LinkatsMulticastVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control LinkatsMulticastIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control LinkatsMulticastEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control LinkatsMulticastComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control LinkatsMulticastDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.packet_header);
        packet.emit(hdr.message);
        packet.emit(hdr.start_of_spin_message);
        packet.emit(hdr.end_of_spin_message);
        packet.emit(hdr.market_open_message);
        packet.emit(hdr.market_close_message);
        packet.emit(hdr.security_message);
        packet.emit(hdr.quote_message);
        packet.emit(hdr.quote_update_message);
        packet.emit(hdr.inside_message);
        packet.emit(hdr.inside_update_message);
        packet.emit(hdr.reference_price_message);
        packet.emit(hdr.reference_price_update_message);
        packet.emit(hdr.extended_security_message);
        packet.emit(hdr.extended_security_no_cusip_message);
        packet.emit(hdr.trade_message);
        packet.emit(hdr.extended_trade_message);
        packet.emit(hdr.fractional_quote_message);
        packet.emit(hdr.fractional_quote_update_message);
        packet.emit(hdr.fractional_inside_message);
        packet.emit(hdr.fractional_inside_update_message);
        packet.emit(hdr.fractional_security_message);
        packet.emit(hdr.fractional_extended_security_message);
        packet.emit(hdr.fractional_extended_security_no_cusip_message);
    }
}

V1Switch(
    LinkatsMulticastParser(),
    LinkatsMulticastVerifyChecksum(),
    LinkatsMulticastIngress(),
    LinkatsMulticastEgress(),
    LinkatsMulticastComputeChecksum(),
    LinkatsMulticastDeparser()
) main;
