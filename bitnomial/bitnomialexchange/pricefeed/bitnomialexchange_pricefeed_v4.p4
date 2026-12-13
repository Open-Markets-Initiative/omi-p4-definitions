// P4_16 (v1model) definition for: Bitnomial BitnomialExchange Pricefeed Btp v4
// 
// Protocol:
//   Organization: Bitnomial
//   Protocol: Pricefeed
//   Encoding: Bitnomial Transfer Protocol
//   Version: 4
//   Date: 12/11/2026
//   Specification: overview.html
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

header btp_header_t {
    bit<16> protocol_id;
    bit<16> version;
    bit<32> sequence_id;
    bit<16> body_encoding;
    bit<16> body_length;
}

header pricefeed_body_t {
    bit<8> pricefeed_message_type;
}

header subscribe_t {
    bit<32> product_count;
    bit<64> product_ids;
}

header unsubscribe_t {
    bit<32> product_count;
    bit<64> product_ids;
}

header list_products_request_t {
    bit<64> list_products_id;
}

header product_listing_t {
    bit<64> list_products_id;
    bit<64> product_id;
}

header product_listing_end_t {
    bit<64> list_products_id;
    bit<32> product_count;
}

header trade_t {
    bit<64> ack_id;
    bit<64> product_id;
    bit<8> taker_side;
    bit<64> price;
    bit<32> quantity;
}

header level_t {
    bit<64> ack_id;
    bit<64> product_id;
    bit<8> side;
    bit<64> price;
    bit<32> quantity;
}

header book_t {
    bit<64> last_ack_id;
    bit<64> product_id;
    bit<32> bids_length;
    bit<64> price;
    bit<32> quantity;
    bit<32> asks_length;
    bit<64> price_2;
    bit<32> quantity_2;
}

header block_trade_t {
    bit<64> ack_id;
    bit<64> product_id;
    bit<64> price;
    bit<32> quantity;
}

header login_body_t {
    bit<8> login_message_type;
}

header login_request_t {
    bit<64> connection_id;
    bit<256> auth_token;
    bit<8> heartbeat_interval;
}

header logout_request_t {
    bit<8> persist_orders;
}

header login_logout_reject_t {
    bit<8> reject_reason;
}

header market_state_message_t {
    bit<8> market_state;
    bit<64> ack_id;
    bit<64> product_id;
}

header disconnect_message_t {
    bit<8> disconnect_reason;
    bit<32> expected_sequence_id;
    bit<32> actual_sequence_id;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    btp_header_t btp_header;
    pricefeed_body_t pricefeed_body;
    subscribe_t subscribe;
    unsubscribe_t unsubscribe;
    list_products_request_t list_products_request;
    product_listing_t product_listing;
    product_listing_end_t product_listing_end;
    trade_t trade;
    level_t level;
    book_t book;
    block_trade_t block_trade;
    login_body_t login_body;
    login_request_t login_request;
    logout_request_t logout_request;
    login_logout_reject_t login_logout_reject;
    market_state_message_t market_state_message;
    disconnect_message_t disconnect_message;
}

parser BitnomialexchangePricefeedParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.btp_header);
        transition select(hdr.btp_header.body_encoding) {
            16w0x5046: parse_pricefeed_body;
            16w0x4c47: parse_login_body;
            16w0x4d53: parse_market_state_message;
            16w0x4842: parse_heartbeat_message;
            16w0x444e: parse_disconnect_message;
            default: accept;
        }
    }

    state parse_pricefeed_body {
        packet.extract(hdr.pricefeed_body);
        meta.dispatched = 1;
        transition select(hdr.pricefeed_body.pricefeed_message_type) {
            8w0x53: parse_subscribe;
            8w0x55: parse_unsubscribe;
            8w0x41: parse_subscribe_all;
            8w0x51: parse_list_products_request;
            8w0x50: parse_product_listing;
            8w0x45: parse_product_listing_end;
            8w0x54: parse_trade;
            8w0x4c: parse_level;
            8w0x42: parse_book;
            8w0x58: parse_block_trade;
            default: accept;
        }
    }

    state parse_subscribe {
        packet.extract(hdr.subscribe);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_unsubscribe {
        packet.extract(hdr.unsubscribe);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_subscribe_all {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_list_products_request {
        packet.extract(hdr.list_products_request);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_product_listing {
        packet.extract(hdr.product_listing);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_product_listing_end {
        packet.extract(hdr.product_listing_end);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trade {
        packet.extract(hdr.trade);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_level {
        packet.extract(hdr.level);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_book {
        packet.extract(hdr.book);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_block_trade {
        packet.extract(hdr.block_trade);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_body {
        packet.extract(hdr.login_body);
        meta.dispatched = 1;
        transition select(hdr.login_body.login_message_type) {
            8w0x4c: parse_login_request;
            8w0x4b: parse_logout_request;
            8w0x41: parse_login_logout_ack;
            8w0x52: parse_login_logout_reject;
            default: accept;
        }
    }

    state parse_login_request {
        packet.extract(hdr.login_request);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_logout_request {
        packet.extract(hdr.logout_request);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_logout_ack {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_logout_reject {
        packet.extract(hdr.login_logout_reject);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_market_state_message {
        packet.extract(hdr.market_state_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_disconnect_message {
        packet.extract(hdr.disconnect_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control BitnomialexchangePricefeedVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control BitnomialexchangePricefeedIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control BitnomialexchangePricefeedEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control BitnomialexchangePricefeedComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control BitnomialexchangePricefeedDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.btp_header);
        packet.emit(hdr.pricefeed_body);
        packet.emit(hdr.subscribe);
        packet.emit(hdr.unsubscribe);
        packet.emit(hdr.list_products_request);
        packet.emit(hdr.product_listing);
        packet.emit(hdr.product_listing_end);
        packet.emit(hdr.trade);
        packet.emit(hdr.level);
        packet.emit(hdr.book);
        packet.emit(hdr.block_trade);
        packet.emit(hdr.login_body);
        packet.emit(hdr.login_request);
        packet.emit(hdr.logout_request);
        packet.emit(hdr.login_logout_reject);
        packet.emit(hdr.market_state_message);
        packet.emit(hdr.disconnect_message);
    }
}

V1Switch(
    BitnomialexchangePricefeedParser(),
    BitnomialexchangePricefeedVerifyChecksum(),
    BitnomialexchangePricefeedIngress(),
    BitnomialexchangePricefeedEgress(),
    BitnomialexchangePricefeedComputeChecksum(),
    BitnomialexchangePricefeedDeparser()
) main;
