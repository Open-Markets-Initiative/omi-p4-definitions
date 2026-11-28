// P4_16 (v1model) definition for: Binance BinanceSpot FixApi Sbe v1.2
// 
// Protocol:
//   Organization: Binance
//   Protocol: Fix Api
//   Encoding: Simple Binary Encoding
//   Version: 1.2
//   Date: 2026-11-11
//   Specification: fix-api (2026-11-24).md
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

header message_header_t {
    bit<32> message_length;
    bit<16> encoding_type;
    bit<16> block_length;
    bit<16> template_id;
    bit<16> schema_id;
    bit<16> version;
    bit<32> seq_num;
    bit<64> sending_time;
}

header heartbeat_message_t {
    bit<8> test_req_id_length;
}

header test_request_message_t {
    bit<8> test_req_id_length;
}

header reject_message_t {
    bit<32> ref_seq_num;
    bit<32> ref_tag_id;
    bit<8> session_reject_reason;
    bit<32> error_code_optional;
    bit<8> ref_msg_type_length;
    bit<16> text_length;
}

header logout_message_t {
    bit<16> text_length;
}

header execution_report_ack_message_t {
    bit<64> order_id;
    bit<64> list_id;
    bit<64> transact_time_optional;
    bit<8> exec_type;
    bit<8> ord_status;
    bit<8> ord_rej_reason;
    bit<32> error_code_optional;
    bit<8> cl_ord_id_length;
    bit<8> symbol_length;
    bit<16> error_text_length;
}

header execution_report_message_t {
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<64> exec_id;
    bit<64> order_id;
    bit<64> order_qty_optional;
    bit<8> ord_type;
    bit<8> side;
    bit<8> exec_inst;
    bit<64> price;
    bit<8> trigger_type;
    bit<8> trigger_action;
    bit<64> trigger_price;
    bit<8> trigger_price_type;
    bit<8> trigger_price_direction;
    bit<64> trigger_trailing_delta_bips;
    bit<8> peg_offset_value;
    bit<8> peg_price_type;
    bit<8> peg_move_type;
    bit<8> peg_offset_type;
    bit<64> pegged_price;
    bit<8> time_in_force;
    bit<64> transact_time_optional;
    bit<64> order_creation_time;
    bit<64> max_floor;
    bit<64> list_id;
    bit<64> cash_order_qty;
    bit<32> target_strategy;
    bit<64> strategy_id;
    bit<8> order_capacity;
    bit<8> self_trade_prevention_mode;
    bit<8> exec_type;
    bit<64> cum_qty;
    bit<64> leaves_qty;
    bit<64> cum_quote_qty;
    bit<8> aggressor_indicator;
    bit<64> trade_id_optional;
    bit<64> last_px;
    bit<64> last_qty;
    bit<8> ord_status;
    bit<64> secondary_order_id;
    bit<64> secondary_external_account_id;
    bit<64> alloc_id;
    bit<8> match_type;
    bit<8> working_floor;
    bit<8> working_indicator;
    bit<64> working_time;
    bit<64> trailing_time;
    bit<64> prevented_match_id;
    bit<64> prevented_execution_price;
    bit<64> prevented_execution_qty;
    bit<64> trade_group_id;
    bit<64> counter_order_id;
    bit<64> prevented_qty;
    bit<64> last_prevented_qty;
    bit<8> sor;
    bit<8> ord_rej_reason;
    bit<32> error_code_optional;
    bit<8> expiry_reason;
    bit<64> quote_notional_limit;
    bit<8> effective_self_trade_prevention_mode;
    bit<8> block_length_uint_8;
    bit<16> num_in_group_uint_16;
}

header execution_report_message_execution_report_message_misc_fees_group_t {
    bit<8> exponent;
    bit<64> misc_fee_amt;
    bit<8> misc_fee_type;
    bit<8> misc_fee_curr_length;
}

header order_cancel_reject_message_t {
    bit<64> order_id;
    bit<64> list_id;
    bit<8> cancel_restrictions;
    bit<8> cxl_rej_response_to;
    bit<32> error_code;
    bit<8> cl_ord_id_length;
    bit<8> orig_cl_ord_id_length;
    bit<8> orig_cl_list_id_length;
    bit<8> symbol_length;
    bit<16> error_text_length;
}

header order_cancel_request_and_new_order_single_message_t {
    bit<8> order_cancel_request_and_new_order_single_mode;
    bit<8> order_rate_limit_exceeded_mode;
    bit<64> order_id;
    bit<8> cancel_restrictions;
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<64> order_qty_optional;
    bit<8> ord_type;
    bit<8> exec_inst;
    bit<64> price;
    bit<8> trigger_type;
    bit<8> trigger_action;
    bit<64> trigger_price;
    bit<8> trigger_price_type;
    bit<8> trigger_price_direction;
    bit<64> trigger_trailing_delta_bips;
    bit<8> peg_offset_value;
    bit<8> peg_price_type;
    bit<8> peg_move_type;
    bit<8> peg_offset_type;
    bit<8> side;
    bit<8> time_in_force;
    bit<64> max_floor;
    bit<64> cash_order_qty;
    bit<32> target_strategy;
    bit<64> strategy_id;
    bit<8> self_trade_prevention_mode;
    bit<64> quote_notional_limit;
    bit<8> cancel_cl_ord_id_length;
    bit<8> orig_cl_ord_id_length;
    bit<8> cl_ord_id_length;
    bit<8> symbol_length;
}

header logon_message_t {
    bit<8> encrypt_method;
    bit<32> heart_bt_int;
    bit<8> reset_seq_num_flag;
    bit<8> message_handling;
    bit<8> response_mode;
    bit<8> execution_report_type;
    bit<8> drop_copy_flag;
    bit<32> recv_window;
    bit<8> sender_comp_id_length;
    bit<8> target_comp_id_length;
    bit<16> raw_data_length;
    bit<16> username_length;
}

header logon_ack_message_t {
    bit<8> encrypt_method;
    bit<32> heart_bt_int;
    bit<8> sbe_schema_id_version_deprecated;
    bit<8> uuid_length;
}

header new_order_single_message_t {
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<64> order_qty_optional;
    bit<8> ord_type;
    bit<8> exec_inst;
    bit<64> price;
    bit<8> trigger_type;
    bit<8> trigger_action;
    bit<64> trigger_price;
    bit<8> trigger_price_type;
    bit<8> trigger_price_direction;
    bit<64> trigger_trailing_delta_bips;
    bit<8> peg_offset_value;
    bit<8> peg_price_type;
    bit<8> peg_move_type;
    bit<8> peg_offset_type;
    bit<8> side;
    bit<8> time_in_force;
    bit<64> max_floor;
    bit<64> cash_order_qty;
    bit<32> target_strategy;
    bit<64> strategy_id;
    bit<8> self_trade_prevention_mode;
    bit<8> sor;
    bit<64> quote_notional_limit;
    bit<8> cl_ord_id_length;
    bit<8> symbol_length;
}

header new_order_list_message_t {
    bit<8> contingency_type;
    bit<8> opo;
    bit<16> block_length_uint_16;
    bit<8> num_in_group_uint_8;
}

header new_order_list_message_new_order_list_message_orders_group_t {
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<64> order_qty_optional;
    bit<8> ord_type;
    bit<8> exec_inst;
    bit<64> price;
    bit<8> trigger_type;
    bit<8> trigger_action;
    bit<64> trigger_price;
    bit<8> trigger_price_type;
    bit<8> trigger_price_direction;
    bit<64> trigger_trailing_delta_bips;
    bit<8> peg_offset_value;
    bit<8> peg_price_type;
    bit<8> peg_move_type;
    bit<8> peg_offset_type;
    bit<8> side;
    bit<8> time_in_force;
    bit<64> max_floor;
    bit<64> cash_order_qty;
    bit<32> target_strategy;
    bit<64> strategy_id;
    bit<8> self_trade_prevention_mode;
    bit<64> quote_notional_limit;
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header order_cancel_request_message_t {
    bit<64> order_id;
    bit<64> list_id;
    bit<8> cancel_restrictions;
    bit<8> cl_ord_id_length;
    bit<8> orig_cl_ord_id_length;
    bit<8> orig_cl_list_id_length;
    bit<8> symbol_length;
}

header list_status_message_t {
    bit<64> list_id;
    bit<8> contingency_type_optional;
    bit<8> list_status_type;
    bit<8> list_order_status;
    bit<8> list_reject_reason;
    bit<64> transact_time_optional;
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header list_status_message_list_status_message_orders_group_t {
    bit<64> order_id;
    bit<8> ord_rej_reason;
    bit<32> error_code_optional;
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header order_mass_cancel_request_message_t {
    bit<8> mass_cancel_request_type;
    bit<8> symbol_length;
    bit<8> cl_ord_id_length;
}

header order_mass_cancel_report_message_t {
    bit<8> mass_cancel_request_type;
    bit<8> mass_cancel_response;
    bit<8> mass_cancel_reject_reason;
    bit<64> total_affected_orders;
    bit<32> error_code_optional;
    bit<8> symbol_length;
    bit<8> cl_ord_id_length;
    bit<16> error_text_length;
}

header order_amend_keep_priority_request_message_t {
    bit<64> order_id;
    bit<8> qty_exponent;
    bit<64> order_qty;
    bit<8> cl_ord_id_length;
    bit<8> orig_cl_ord_id_length;
    bit<8> symbol_length;
}

header order_amend_reject_message_t {
    bit<64> order_id;
    bit<8> qty_exponent;
    bit<64> order_qty;
    bit<32> error_code;
    bit<8> cl_ord_id_length;
    bit<8> orig_cl_ord_id_length;
    bit<8> symbol_length;
    bit<16> error_text_length;
}

header limit_query_message_t {
    bit<8> req_id_length;
}

header limit_response_message_t {
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header limit_response_message_limit_response_message_limit_indicators_group_t {
    bit<8> limit_type;
    bit<64> limit_count;
    bit<64> limit_max;
    bit<32> limit_reset_interval;
    bit<8> limit_reset_interval_resolution;
}

header instrument_list_request_message_t {
    bit<8> instrument_list_request_type;
    bit<8> instrument_req_id_length;
    bit<8> symbol_length;
}

header instrument_list_message_t {
    bit<16> block_length_uint_16;
    bit<16> num_in_group_uint_16;
}

header instrument_list_message_instrument_list_message_related_sym_group_t {
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<64> min_trade_vol;
    bit<64> max_trade_vol;
    bit<64> min_qty_increment;
    bit<64> market_min_trade_vol;
    bit<64> market_max_trade_vol;
    bit<64> market_min_qty_increment;
    bit<64> start_price_range;
    bit<64> end_price_range;
    bit<64> min_price_increment;
    bit<8> symbol_length;
    bit<8> currency_length;
}

header market_data_request_message_t {
    bit<8> subscription_request_type;
    bit<16> market_depth;
    bit<8> aggregated_book;
    bit<16> block_length_uint_16;
    bit<16> num_in_group_uint_16;
}

header market_data_request_message_market_data_request_message_related_sym_group_t {
    bit<8> symbol_length;
}

header market_data_request_message_market_data_request_message_m_d_entry_types_group_header_t {
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header market_data_request_message_market_data_request_message_m_d_entry_types_group_t {
    bit<8> md_entry_type;
}

header market_data_request_reject_message_t {
    bit<8> md_req_rej_reason;
    bit<32> error_code_optional;
    bit<8> md_req_id_length;
    bit<16> text_length;
}

header market_data_snapshot_message_t {
    bit<64> last_book_update_id_optional;
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<8> block_length_uint_8;
    bit<16> num_in_group_uint_16;
}

header market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_t {
    bit<64> md_entry_px;
    bit<64> md_entry_size;
}

header market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_header_t {
    bit<8> block_length_uint_8;
    bit<16> num_in_group_uint_16;
}

header market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_t {
    bit<64> md_entry_px;
    bit<64> md_entry_size;
}

header market_data_incremental_trade_message_t {
    bit<64> transact_time;
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<16> block_length_uint_16;
    bit<32> num_in_group_uint_32;
}

header market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_t {
    bit<64> trade_id;
    bit<64> md_entry_px;
    bit<64> md_entry_size;
    bit<8> aggressor_side;
}

header market_data_incremental_book_ticker_message_t {
    bit<64> last_book_update_id;
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_t {
    bit<64> md_entry_px;
    bit<64> md_entry_size_optional;
}

header market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_header_t {
    bit<8> block_length_uint_8;
    bit<8> num_in_group_uint_8;
}

header market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_t {
    bit<64> md_entry_px;
    bit<64> md_entry_size_optional;
}

header market_data_incremental_depth_message_t {
    bit<64> first_book_update_id;
    bit<64> last_book_update_id;
    bit<8> price_exponent;
    bit<8> qty_exponent;
    bit<8> block_length_uint_8;
    bit<16> num_in_group_uint_16;
}

header market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_t {
    bit<64> md_entry_px;
    bit<64> md_entry_size_optional;
}

header market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_header_t {
    bit<8> block_length_uint_8;
    bit<16> num_in_group_uint_16;
}

header market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_t {
    bit<64> md_entry_px;
    bit<64> md_entry_size_optional;
}

header news_message_t {
    bit<16> headline_length;
}

struct metadata_t {
    bit<1> dispatched;
    bit<16> execution_report_message_execution_report_message_misc_fees_group_remaining;
    bit<8> new_order_list_message_new_order_list_message_orders_group_remaining;
    bit<8> list_status_message_list_status_message_orders_group_remaining;
    bit<8> limit_response_message_limit_response_message_limit_indicators_group_remaining;
    bit<16> instrument_list_message_instrument_list_message_related_sym_group_remaining;
    bit<16> market_data_request_message_market_data_request_message_related_sym_group_remaining;
    bit<8> market_data_request_message_market_data_request_message_m_d_entry_types_group_remaining;
    bit<16> market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_remaining;
    bit<16> market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_remaining;
    bit<32> market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_remaining;
    bit<8> market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_remaining;
    bit<8> market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_remaining;
    bit<16> market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_remaining;
    bit<16> market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_remaining;
}

struct headers_t {
    message_header_t message_header;
    heartbeat_message_t heartbeat_message;
    test_request_message_t test_request_message;
    reject_message_t reject_message;
    logout_message_t logout_message;
    execution_report_ack_message_t execution_report_ack_message;
    execution_report_message_t execution_report_message;
    execution_report_message_execution_report_message_misc_fees_group_t execution_report_message_execution_report_message_misc_fees_group[MAX_MESSAGES];
    order_cancel_reject_message_t order_cancel_reject_message;
    order_cancel_request_and_new_order_single_message_t order_cancel_request_and_new_order_single_message;
    logon_message_t logon_message;
    logon_ack_message_t logon_ack_message;
    new_order_single_message_t new_order_single_message;
    new_order_list_message_t new_order_list_message;
    new_order_list_message_new_order_list_message_orders_group_t new_order_list_message_new_order_list_message_orders_group[MAX_MESSAGES];
    order_cancel_request_message_t order_cancel_request_message;
    list_status_message_t list_status_message;
    list_status_message_list_status_message_orders_group_t list_status_message_list_status_message_orders_group[MAX_MESSAGES];
    order_mass_cancel_request_message_t order_mass_cancel_request_message;
    order_mass_cancel_report_message_t order_mass_cancel_report_message;
    order_amend_keep_priority_request_message_t order_amend_keep_priority_request_message;
    order_amend_reject_message_t order_amend_reject_message;
    limit_query_message_t limit_query_message;
    limit_response_message_t limit_response_message;
    limit_response_message_limit_response_message_limit_indicators_group_t limit_response_message_limit_response_message_limit_indicators_group[MAX_MESSAGES];
    instrument_list_request_message_t instrument_list_request_message;
    instrument_list_message_t instrument_list_message;
    instrument_list_message_instrument_list_message_related_sym_group_t instrument_list_message_instrument_list_message_related_sym_group[MAX_MESSAGES];
    market_data_request_message_t market_data_request_message;
    market_data_request_message_market_data_request_message_related_sym_group_t market_data_request_message_market_data_request_message_related_sym_group[MAX_MESSAGES];
    market_data_request_message_market_data_request_message_m_d_entry_types_group_header_t market_data_request_message_market_data_request_message_m_d_entry_types_group_header;
    market_data_request_message_market_data_request_message_m_d_entry_types_group_t market_data_request_message_market_data_request_message_m_d_entry_types_group[MAX_MESSAGES];
    market_data_request_reject_message_t market_data_request_reject_message;
    market_data_snapshot_message_t market_data_snapshot_message;
    market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_t market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group[MAX_MESSAGES];
    market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_header_t market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_header;
    market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_t market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group[MAX_MESSAGES];
    market_data_incremental_trade_message_t market_data_incremental_trade_message;
    market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_t market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group[MAX_MESSAGES];
    market_data_incremental_book_ticker_message_t market_data_incremental_book_ticker_message;
    market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_t market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group[MAX_MESSAGES];
    market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_header_t market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_header;
    market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_t market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group[MAX_MESSAGES];
    market_data_incremental_depth_message_t market_data_incremental_depth_message;
    market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_t market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group[MAX_MESSAGES];
    market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_header_t market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_header;
    market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_t market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group[MAX_MESSAGES];
    news_message_t news_message;
}

parser BinancespotFixapiParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.message_header);
        transition select(hdr.message_header.template_id) {
            16w0x214e: parse_heartbeat_message;
            16w0x224e: parse_test_request_message;
            16w0x234e: parse_reject_message;
            16w0x244e: parse_logout_message;
            16w0xc600: parse_execution_report_ack_message;
            16w0x6200: parse_execution_report_message;
            16w0x6000: parse_order_cancel_reject_message;
            16w0x6100: parse_order_cancel_request_and_new_order_single_message;
            16w0x284e: parse_logon_message;
            16w0x294e: parse_logon_ack_message;
            16w0x6300: parse_new_order_single_message;
            16w0x6400: parse_new_order_list_message;
            16w0x6500: parse_order_cancel_request_message;
            16w0x6600: parse_list_status_message;
            16w0x6700: parse_order_mass_cancel_request_message;
            16w0x6800: parse_order_mass_cancel_report_message;
            16w0x6900: parse_order_amend_keep_priority_request_message;
            16w0x6a00: parse_order_amend_reject_message;
            16w0x7800: parse_limit_query_message;
            16w0x7900: parse_limit_response_message;
            16w0xc800: parse_instrument_list_request_message;
            16w0xc900: parse_instrument_list_message;
            16w0xca00: parse_market_data_request_message;
            16w0xcb00: parse_market_data_request_reject_message;
            16w0xcc00: parse_market_data_snapshot_message;
            16w0xcd00: parse_market_data_incremental_trade_message;
            16w0xce00: parse_market_data_incremental_book_ticker_message;
            16w0xcf00: parse_market_data_incremental_depth_message;
            16w0x844e: parse_news_message;
            default: accept;
        }
    }

    state parse_heartbeat_message {
        packet.extract(hdr.heartbeat_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_test_request_message {
        packet.extract(hdr.test_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_reject_message {
        packet.extract(hdr.reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_logout_message {
        packet.extract(hdr.logout_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_ack_message {
        packet.extract(hdr.execution_report_ack_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_message {
        packet.extract(hdr.execution_report_message);
        meta.dispatched = 1;
        meta.execution_report_message_execution_report_message_misc_fees_group_remaining = hdr.execution_report_message.num_in_group_uint_16;
        transition select(meta.execution_report_message_execution_report_message_misc_fees_group_remaining) {
            16w0: accept;
            default: parse_execution_report_message_execution_report_message_misc_fees_group;
        }
    }

    state parse_execution_report_message_execution_report_message_misc_fees_group {
        packet.extract(hdr.execution_report_message_execution_report_message_misc_fees_group.next);
        meta.execution_report_message_execution_report_message_misc_fees_group_remaining = meta.execution_report_message_execution_report_message_misc_fees_group_remaining - 1;
        transition select(meta.execution_report_message_execution_report_message_misc_fees_group_remaining) {
            16w0: accept;
            default: parse_execution_report_message_execution_report_message_misc_fees_group;
        }
    }

    state parse_order_cancel_reject_message {
        packet.extract(hdr.order_cancel_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_cancel_request_and_new_order_single_message {
        packet.extract(hdr.order_cancel_request_and_new_order_single_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_logon_message {
        packet.extract(hdr.logon_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_logon_ack_message {
        packet.extract(hdr.logon_ack_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_new_order_single_message {
        packet.extract(hdr.new_order_single_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_new_order_list_message {
        packet.extract(hdr.new_order_list_message);
        meta.dispatched = 1;
        meta.new_order_list_message_new_order_list_message_orders_group_remaining = hdr.new_order_list_message.num_in_group_uint_8;
        transition select(meta.new_order_list_message_new_order_list_message_orders_group_remaining) {
            8w0: accept;
            default: parse_new_order_list_message_new_order_list_message_orders_group;
        }
    }

    state parse_new_order_list_message_new_order_list_message_orders_group {
        packet.extract(hdr.new_order_list_message_new_order_list_message_orders_group.next);
        meta.new_order_list_message_new_order_list_message_orders_group_remaining = meta.new_order_list_message_new_order_list_message_orders_group_remaining - 1;
        transition select(meta.new_order_list_message_new_order_list_message_orders_group_remaining) {
            8w0: accept;
            default: parse_new_order_list_message_new_order_list_message_orders_group;
        }
    }

    state parse_order_cancel_request_message {
        packet.extract(hdr.order_cancel_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_list_status_message {
        packet.extract(hdr.list_status_message);
        meta.dispatched = 1;
        meta.list_status_message_list_status_message_orders_group_remaining = hdr.list_status_message.num_in_group_uint_8;
        transition select(meta.list_status_message_list_status_message_orders_group_remaining) {
            8w0: accept;
            default: parse_list_status_message_list_status_message_orders_group;
        }
    }

    state parse_list_status_message_list_status_message_orders_group {
        packet.extract(hdr.list_status_message_list_status_message_orders_group.next);
        meta.list_status_message_list_status_message_orders_group_remaining = meta.list_status_message_list_status_message_orders_group_remaining - 1;
        transition select(meta.list_status_message_list_status_message_orders_group_remaining) {
            8w0: accept;
            default: parse_list_status_message_list_status_message_orders_group;
        }
    }

    state parse_order_mass_cancel_request_message {
        packet.extract(hdr.order_mass_cancel_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_mass_cancel_report_message {
        packet.extract(hdr.order_mass_cancel_report_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_amend_keep_priority_request_message {
        packet.extract(hdr.order_amend_keep_priority_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_amend_reject_message {
        packet.extract(hdr.order_amend_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_limit_query_message {
        packet.extract(hdr.limit_query_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_limit_response_message {
        packet.extract(hdr.limit_response_message);
        meta.dispatched = 1;
        meta.limit_response_message_limit_response_message_limit_indicators_group_remaining = hdr.limit_response_message.num_in_group_uint_8;
        transition select(meta.limit_response_message_limit_response_message_limit_indicators_group_remaining) {
            8w0: accept;
            default: parse_limit_response_message_limit_response_message_limit_indicators_group;
        }
    }

    state parse_limit_response_message_limit_response_message_limit_indicators_group {
        packet.extract(hdr.limit_response_message_limit_response_message_limit_indicators_group.next);
        meta.limit_response_message_limit_response_message_limit_indicators_group_remaining = meta.limit_response_message_limit_response_message_limit_indicators_group_remaining - 1;
        transition select(meta.limit_response_message_limit_response_message_limit_indicators_group_remaining) {
            8w0: accept;
            default: parse_limit_response_message_limit_response_message_limit_indicators_group;
        }
    }

    state parse_instrument_list_request_message {
        packet.extract(hdr.instrument_list_request_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_instrument_list_message {
        packet.extract(hdr.instrument_list_message);
        meta.dispatched = 1;
        meta.instrument_list_message_instrument_list_message_related_sym_group_remaining = hdr.instrument_list_message.num_in_group_uint_16;
        transition select(meta.instrument_list_message_instrument_list_message_related_sym_group_remaining) {
            16w0: accept;
            default: parse_instrument_list_message_instrument_list_message_related_sym_group;
        }
    }

    state parse_instrument_list_message_instrument_list_message_related_sym_group {
        packet.extract(hdr.instrument_list_message_instrument_list_message_related_sym_group.next);
        meta.instrument_list_message_instrument_list_message_related_sym_group_remaining = meta.instrument_list_message_instrument_list_message_related_sym_group_remaining - 1;
        transition select(meta.instrument_list_message_instrument_list_message_related_sym_group_remaining) {
            16w0: accept;
            default: parse_instrument_list_message_instrument_list_message_related_sym_group;
        }
    }

    state parse_market_data_request_message {
        packet.extract(hdr.market_data_request_message);
        meta.dispatched = 1;
        meta.market_data_request_message_market_data_request_message_related_sym_group_remaining = hdr.market_data_request_message.num_in_group_uint_16;
        transition select(meta.market_data_request_message_market_data_request_message_related_sym_group_remaining) {
            16w0: read_market_data_request_message_market_data_request_message_m_d_entry_types_group;
            default: parse_market_data_request_message_market_data_request_message_related_sym_group;
        }
    }

    state parse_market_data_request_message_market_data_request_message_related_sym_group {
        packet.extract(hdr.market_data_request_message_market_data_request_message_related_sym_group.next);
        meta.market_data_request_message_market_data_request_message_related_sym_group_remaining = meta.market_data_request_message_market_data_request_message_related_sym_group_remaining - 1;
        transition select(meta.market_data_request_message_market_data_request_message_related_sym_group_remaining) {
            16w0: read_market_data_request_message_market_data_request_message_m_d_entry_types_group;
            default: parse_market_data_request_message_market_data_request_message_related_sym_group;
        }
    }

    state read_market_data_request_message_market_data_request_message_m_d_entry_types_group {
        packet.extract(hdr.market_data_request_message_market_data_request_message_m_d_entry_types_group_header);
        meta.market_data_request_message_market_data_request_message_m_d_entry_types_group_remaining = hdr.market_data_request_message_market_data_request_message_m_d_entry_types_group_header.num_in_group_uint_8;
        transition select(meta.market_data_request_message_market_data_request_message_m_d_entry_types_group_remaining) {
            8w0: accept;
            default: parse_market_data_request_message_market_data_request_message_m_d_entry_types_group;
        }
    }

    state parse_market_data_request_message_market_data_request_message_m_d_entry_types_group {
        packet.extract(hdr.market_data_request_message_market_data_request_message_m_d_entry_types_group.next);
        meta.market_data_request_message_market_data_request_message_m_d_entry_types_group_remaining = meta.market_data_request_message_market_data_request_message_m_d_entry_types_group_remaining - 1;
        transition select(meta.market_data_request_message_market_data_request_message_m_d_entry_types_group_remaining) {
            8w0: accept;
            default: parse_market_data_request_message_market_data_request_message_m_d_entry_types_group;
        }
    }

    state parse_market_data_request_reject_message {
        packet.extract(hdr.market_data_request_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_market_data_snapshot_message {
        packet.extract(hdr.market_data_snapshot_message);
        meta.dispatched = 1;
        meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_remaining = hdr.market_data_snapshot_message.num_in_group_uint_16;
        transition select(meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_remaining) {
            16w0: read_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group;
            default: parse_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group;
        }
    }

    state parse_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group {
        packet.extract(hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group.next);
        meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_remaining = meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_remaining - 1;
        transition select(meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group_remaining) {
            16w0: read_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group;
            default: parse_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group;
        }
    }

    state read_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group {
        packet.extract(hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_header);
        meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_remaining = hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_header.num_in_group_uint_16;
        transition select(meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_remaining) {
            16w0: accept;
            default: parse_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group;
        }
    }

    state parse_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group {
        packet.extract(hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group.next);
        meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_remaining = meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_remaining - 1;
        transition select(meta.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_remaining) {
            16w0: accept;
            default: parse_market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group;
        }
    }

    state parse_market_data_incremental_trade_message {
        packet.extract(hdr.market_data_incremental_trade_message);
        meta.dispatched = 1;
        meta.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_remaining = hdr.market_data_incremental_trade_message.num_in_group_uint_32;
        transition select(meta.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_remaining) {
            32w0: accept;
            default: parse_market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group;
        }
    }

    state parse_market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group {
        packet.extract(hdr.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group.next);
        meta.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_remaining = meta.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_remaining - 1;
        transition select(meta.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group_remaining) {
            32w0: accept;
            default: parse_market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group;
        }
    }

    state parse_market_data_incremental_book_ticker_message {
        packet.extract(hdr.market_data_incremental_book_ticker_message);
        meta.dispatched = 1;
        meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_remaining = hdr.market_data_incremental_book_ticker_message.num_in_group_uint_8;
        transition select(meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_remaining) {
            8w0: read_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group;
            default: parse_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group;
        }
    }

    state parse_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group {
        packet.extract(hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group.next);
        meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_remaining = meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_remaining - 1;
        transition select(meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group_remaining) {
            8w0: read_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group;
            default: parse_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group;
        }
    }

    state read_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group {
        packet.extract(hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_header);
        meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_remaining = hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_header.num_in_group_uint_8;
        transition select(meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_remaining) {
            8w0: accept;
            default: parse_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group;
        }
    }

    state parse_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group {
        packet.extract(hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group.next);
        meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_remaining = meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_remaining - 1;
        transition select(meta.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_remaining) {
            8w0: accept;
            default: parse_market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group;
        }
    }

    state parse_market_data_incremental_depth_message {
        packet.extract(hdr.market_data_incremental_depth_message);
        meta.dispatched = 1;
        meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_remaining = hdr.market_data_incremental_depth_message.num_in_group_uint_16;
        transition select(meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_remaining) {
            16w0: read_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group;
            default: parse_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group;
        }
    }

    state parse_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group {
        packet.extract(hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group.next);
        meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_remaining = meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_remaining - 1;
        transition select(meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group_remaining) {
            16w0: read_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group;
            default: parse_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group;
        }
    }

    state read_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group {
        packet.extract(hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_header);
        meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_remaining = hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_header.num_in_group_uint_16;
        transition select(meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_remaining) {
            16w0: accept;
            default: parse_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group;
        }
    }

    state parse_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group {
        packet.extract(hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group.next);
        meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_remaining = meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_remaining - 1;
        transition select(meta.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_remaining) {
            16w0: accept;
            default: parse_market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group;
        }
    }

    state parse_news_message {
        packet.extract(hdr.news_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control BinancespotFixapiVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control BinancespotFixapiIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control BinancespotFixapiEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control BinancespotFixapiComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control BinancespotFixapiDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.message_header);
        packet.emit(hdr.heartbeat_message);
        packet.emit(hdr.test_request_message);
        packet.emit(hdr.reject_message);
        packet.emit(hdr.logout_message);
        packet.emit(hdr.execution_report_ack_message);
        packet.emit(hdr.execution_report_message);
        packet.emit(hdr.execution_report_message_execution_report_message_misc_fees_group);
        packet.emit(hdr.order_cancel_reject_message);
        packet.emit(hdr.order_cancel_request_and_new_order_single_message);
        packet.emit(hdr.logon_message);
        packet.emit(hdr.logon_ack_message);
        packet.emit(hdr.new_order_single_message);
        packet.emit(hdr.new_order_list_message);
        packet.emit(hdr.new_order_list_message_new_order_list_message_orders_group);
        packet.emit(hdr.order_cancel_request_message);
        packet.emit(hdr.list_status_message);
        packet.emit(hdr.list_status_message_list_status_message_orders_group);
        packet.emit(hdr.order_mass_cancel_request_message);
        packet.emit(hdr.order_mass_cancel_report_message);
        packet.emit(hdr.order_amend_keep_priority_request_message);
        packet.emit(hdr.order_amend_reject_message);
        packet.emit(hdr.limit_query_message);
        packet.emit(hdr.limit_response_message);
        packet.emit(hdr.limit_response_message_limit_response_message_limit_indicators_group);
        packet.emit(hdr.instrument_list_request_message);
        packet.emit(hdr.instrument_list_message);
        packet.emit(hdr.instrument_list_message_instrument_list_message_related_sym_group);
        packet.emit(hdr.market_data_request_message);
        packet.emit(hdr.market_data_request_message_market_data_request_message_related_sym_group);
        packet.emit(hdr.market_data_request_message_market_data_request_message_m_d_entry_types_group_header);
        packet.emit(hdr.market_data_request_message_market_data_request_message_m_d_entry_types_group);
        packet.emit(hdr.market_data_request_reject_message);
        packet.emit(hdr.market_data_snapshot_message);
        packet.emit(hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_bids_group);
        packet.emit(hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group_header);
        packet.emit(hdr.market_data_snapshot_message_market_data_snapshot_message_m_d_entries_asks_group);
        packet.emit(hdr.market_data_incremental_trade_message);
        packet.emit(hdr.market_data_incremental_trade_message_market_data_incremental_trade_message_m_d_entries_group);
        packet.emit(hdr.market_data_incremental_book_ticker_message);
        packet.emit(hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_bids_group);
        packet.emit(hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group_header);
        packet.emit(hdr.market_data_incremental_book_ticker_message_market_data_incremental_book_ticker_message_m_d_entries_asks_group);
        packet.emit(hdr.market_data_incremental_depth_message);
        packet.emit(hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_bids_group);
        packet.emit(hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group_header);
        packet.emit(hdr.market_data_incremental_depth_message_market_data_incremental_depth_message_m_d_entries_asks_group);
        packet.emit(hdr.news_message);
    }
}

V1Switch(
    BinancespotFixapiParser(),
    BinancespotFixapiVerifyChecksum(),
    BinancespotFixapiIngress(),
    BinancespotFixapiEgress(),
    BinancespotFixapiComputeChecksum(),
    BinancespotFixapiDeparser()
) main;
