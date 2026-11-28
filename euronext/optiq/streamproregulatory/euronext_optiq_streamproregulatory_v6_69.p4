// P4_16 (v1model) definition for: Euronext Optiq StreamProRegulatory Sbe v6.69
// 
// Protocol:
//   Organization: Euronext
//   Protocol: Stream Pro Regulatory
//   Encoding: Simple Binary Encoding
//   Version: 6.69
//   Date: 2/6/2026
//   Specification: euronext-stream-pro-interface-specifications-v-63620.pdf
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

header market_data_packet_header_t {
    bit<64> packet_time;
    bit<32> packet_sequence_number;
    bit<16> packet_flags;
    bit<16> channel_id;
    bit<16> frame;
    bit<16> block_length;
    bit<16> template_id;
    bit<16> schema_id;
    bit<16> version;
}

header rts_1_pre_trade_transparency_message_t {
    bit<224> update_date_and_time;
    bit<96> instrument_identification_code;
    bit<32> side;
    bit<160> market_maker;
    bit<160> price;
    bit<24> price_currency;
    bit<32> price_notation;
    bit<160> quantity;
    bit<24> quantity_currency;
    bit<144> aggregated_number_of_orders_and_quotes;
    bit<32> venue;
    bit<32> trading_system_type;
    bit<32> trading_phase;
    bit<224> publication_date_and_time;
}

header rts_1_post_trade_transparency_message_t {
    bit<224> trading_date_and_time;
    bit<96> instrument_identification_code;
    bit<160> price;
    bit<32> missing_price;
    bit<24> price_currency;
    bit<32> price_notation;
    bit<160> quantity;
    bit<32> venue_of_execution;
    bit<32> third_country_trading_venue_execution;
    bit<32> trading_system_type;
    bit<224> publication_date_and_time;
    bit<32> venue_of_publication;
    bit<416> transaction_identification_code;
    bit<800> flags;
}

header rts_2_post_trade_transparency_message_t {
    bit<224> trading_date_and_time;
    bit<96> instrument_identification_code;
    bit<160> price;
    bit<32> missing_price;
    bit<24> price_currency;
    bit<32> price_notation;
    bit<160> quantity;
    bit<160> quantity_in_measurement_unit;
    bit<32> notation_of_the_quantity_in_measurement_unit;
    bit<160> notional_amount;
    bit<24> notional_currency;
    bit<32> venue_of_execution;
    bit<32> third_country_trading_venue_execution;
    bit<224> publication_date_and_time;
    bit<32> venue_of_publication;
    bit<416> transaction_identification_code;
    bit<40> transaction_to_be_cleared;
    bit<800> flags;
    bit<32> trading_system;
    bit<160> number_of_transactions;
}

header channels_configuration_message_t {
    bit<2040> message_name;
    bit<16> session_trading_day;
    bit<160> kafka_topic_name;
    bit<2040> kafka_topic_content_label;
    bit<2040> data_set_family;
    bit<8> environment;
    bit<8> partition_number;
    bit<8> optiq_segment;
    bit<8> subsegment;
    bit<8> channel_type;
    bit<8> emitter_type;
}

struct metadata_t {
    bit<1> dispatched;
}

struct headers_t {
    market_data_packet_header_t market_data_packet_header;
    rts_1_pre_trade_transparency_message_t rts_1_pre_trade_transparency_message;
    rts_1_post_trade_transparency_message_t rts_1_post_trade_transparency_message;
    rts_2_post_trade_transparency_message_t rts_2_post_trade_transparency_message;
    channels_configuration_message_t channels_configuration_message;
}

parser EuronextOptiqStreamproregulatoryParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.market_data_packet_header);
        transition select(hdr.market_data_packet_header.template_id) {
            16w0x2203: parse_rts_1_pre_trade_transparency_message;
            16w0x2303: parse_rts_1_post_trade_transparency_message;
            16w0x2403: parse_rts_2_post_trade_transparency_message;
            16w0x2503: parse_channels_configuration_message;
            default: accept;
        }
    }

    state parse_rts_1_pre_trade_transparency_message {
        packet.extract(hdr.rts_1_pre_trade_transparency_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_rts_1_post_trade_transparency_message {
        packet.extract(hdr.rts_1_post_trade_transparency_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_rts_2_post_trade_transparency_message {
        packet.extract(hdr.rts_2_post_trade_transparency_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_channels_configuration_message {
        packet.extract(hdr.channels_configuration_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control EuronextOptiqStreamproregulatoryVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control EuronextOptiqStreamproregulatoryIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control EuronextOptiqStreamproregulatoryEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control EuronextOptiqStreamproregulatoryComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control EuronextOptiqStreamproregulatoryDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.market_data_packet_header);
        packet.emit(hdr.rts_1_pre_trade_transparency_message);
        packet.emit(hdr.rts_1_post_trade_transparency_message);
        packet.emit(hdr.rts_2_post_trade_transparency_message);
        packet.emit(hdr.channels_configuration_message);
    }
}

V1Switch(
    EuronextOptiqStreamproregulatoryParser(),
    EuronextOptiqStreamproregulatoryVerifyChecksum(),
    EuronextOptiqStreamproregulatoryIngress(),
    EuronextOptiqStreamproregulatoryEgress(),
    EuronextOptiqStreamproregulatoryComputeChecksum(),
    EuronextOptiqStreamproregulatoryDeparser()
) main;
