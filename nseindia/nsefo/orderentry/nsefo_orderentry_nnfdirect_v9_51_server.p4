// P4_16 (v1model) definition for: NseIndia NseFo OrderEntry NnfDirect v9.51
// 
// Protocol:
//   Organization: National Stock Exchange of India Ltd
//   Protocol: Order Entry
//   Encoding: Non-Neat Front End Direct Interface
//   Version: 9.51
//   Date: 11/4/2026
//   Specification: TP_FO_Trimmed_NNF_PROTOCOL_9.51_20261104171914.pdf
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
    bit<16> packet_length;
    bit<32> packet_sequence_number;
}

header server_registration_packet_t {
    bit<128> registration_checksum;
    bit<16> transaction_code;
    bit<32> log_time;
    bit<16> alpha_char;
    bit<32> trader_id;
    bit<16> error_code;
    bit<64> header_timestamp;
    bit<64> time_stamp_1;
    bit<64> time_stamp_2;
    bit<16> message_length;
}

header sign_on_request_out_message_t {
    bit<32> user_id;
    bit<64> reserved_8;
    bit<64> password;
    bit<64> second_reserved_8;
    bit<64> new_password;
    bit<208> trader_name;
    bit<32> last_password_change_date;
    bit<40> broker_id;
    bit<8> reserved_1;
    bit<16> branch_id;
    bit<32> version_number;
    bit<32> end_time;
    bit<8> second_reserved_1;
    bit<400> colour;
    bit<8> third_reserved_1;
    bit<16> user_type;
    bit<64> sequence_number;
    bit<112> reserved_14;
    bit<8> broker_status;
    bit<8> show_index;
    bit<1> normal_market;
    bit<1> oddlot_market;
    bit<1> spot_market;
    bit<1> auction_market;
    bit<11> reserved_212;
    bit<1> pre_open;
    bit<16> member_type;
    bit<8> clearing_status;
    bit<200> broker_name;
    bit<128> reserved_16;
    bit<128> second_reserved_16;
    bit<128> third_reserved_16;
}

header sign_off_request_out_message_t {
    bit<32> user_id;
    bit<1160> reserved_145;
}

header system_information_out_message_t {
    bit<16> market_status_normal;
    bit<16> market_status_oddlot;
    bit<16> market_status_spot;
    bit<16> market_status_auction;
    bit<16> ex_market_status_normal;
    bit<16> ex_market_status_oddlot;
    bit<16> ex_market_status_spot;
    bit<16> ex_market_status_auction;
    bit<16> pl_market_status_normal;
    bit<16> pl_market_status_oddlot;
    bit<16> pl_market_status_spot;
    bit<16> pl_market_status_auction;
    bit<8> update_portfolio;
    bit<8> reserved_1;
    bit<32> market_index;
    bit<16> default_settlement_period_normal;
    bit<16> default_settlement_period_spot;
    bit<16> default_settlement_period_auction;
    bit<16> competitor_period;
    bit<16> solicitor_period;
    bit<16> warning_percent;
    bit<16> volume_freeze_percent;
    bit<16> snap_quote_time;
    bit<16> reserved_2;
    bit<32> board_lot_quantity;
    bit<32> tick_size;
    bit<16> maximum_gtc_days;
    bit<1> eligible_aon;
    bit<1> minimum_fill;
    bit<1> books_merged;
    bit<13> reserved_113;
    bit<16> disclosed_quantity_percent_allowed;
    bit<32> risk_free_interest_rate;
}

header gateway_router_response_message_t {
    bit<16> box_id;
    bit<40> broker_id;
    bit<8> filler;
    bit<128> ip_address;
    bit<32> port;
    bit<64> session_key;
    bit<256> cryptographic_key;
}

header existing_encryption_tail_t {
    bit<128> cryptographic_iv;
}

header new_encryption_tail_t {
    bit<64> static_cryptographic_iv;
    bit<64> dynamic_cryptographic_iv;
    bit<96> cryptographic_additional_key;
}

header update_local_database_header_message_t {
    bit<16> reserved_2;
}

header update_local_database_trailer_message_t {
    bit<16> reserved_2;
}

header update_local_database_data_message_t {
    bit<32> inner_trader_id;
    bit<32> inner_log_time;
    bit<16> inner_alpha_char;
    bit<16> inner_transaction_code;
    bit<16> inner_error_code;
    bit<64> inner_timestamp;
    bit<64> inner_time_stamp_1;
    bit<64> inner_time_stamp_2;
    bit<16> inner_message_length;
}

header security_master_change_message_t {
    bit<32> token;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<16> series;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<16> permitted_to_trade;
    bit<64> issued_capital;
    bit<32> warning_quantity;
    bit<32> freeze_quantity;
    bit<96> credit_rating;
}

header security_master_change_message_st_sec_eligibility_per_mkt_t {
    bit<1> eligibility;
    bit<7> reserved_17;
    bit<8> filler;
    bit<16> status;
}

header participant_master_change_message_t {
    bit<96> participant_id;
    bit<200> participant_name;
    bit<8> participant_status;
    bit<32> participant_update_date_time;
    bit<8> delete_flag;
}

header security_status_change_message_t {
    bit<16> number_of_records;
}

header security_status_change_message_token_and_eligibility_t {
    bit<32> token;
}

header instrument_master_change_message_t {
    bit<16> instrument_id;
    bit<48> instrument_name;
    bit<200> instrument_description;
    bit<32> instrument_update_time;
    bit<8> delete_flag;
}

header download_index_t {
    bit<16> no_of_records;
}

header download_index_download_index_details_t {
    bit<120> index_name;
    bit<32> token;
    bit<32> last_update_date_time;
    bit<8> reserved_1;
}

header download_index_map_t {
    bit<16> no_of_records;
}

header download_index_map_bcast_index_map_details_t {
    bit<208> bcast_name;
    bit<80> changed_name;
    bit<8> delete_flag;
    bit<32> last_update_date_time;
}

header message_record_message_t {
    bit<16> inner_transaction_code;
    bit<32> inner_log_time;
    bit<16> inner_alpha_char;
    bit<32> inner_trader_id;
    bit<16> inner_error_code;
    bit<64> inner_timestamp;
    bit<64> inner_time_stamp_1;
    bit<64> inner_time_stamp_2;
    bit<16> inner_message_length;
}

header broadcast_journal_vct_message_t {
    bit<16> branch_number;
    bit<40> broker_number;
    bit<24> action_code;
    bit<1> trader_work_station;
    bit<1> control_work_station;
    bit<1> tandem;
    bit<1> journalling_required;
    bit<12> reserved_112;
    bit<208> reserved_26;
    bit<16> broad_cast_message_length;
    bit<1912> broad_cast_message;
}

header market_status_body_t {
    bit<32> token;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<16> series;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<16> market_type;
    bit<1> trader_work_station;
    bit<1> control_work_station;
    bit<1> tandem;
    bit<1> journalling_required;
    bit<12> reserved_112;
    bit<16> broad_cast_message_length;
    bit<1912> broad_cast_message;
}

header download_reference_price_t {
    bit<16> reference_price_records;
}

header download_reference_price_reference_price_record_t {
    bit<48> reference_price_instrument_name;
    bit<80> reference_price_symbol;
    bit<16> reference_price_series;
    bit<32> reference_price_expiry_date;
    bit<32> reference_price_strike_price;
    bit<16> reference_price_option_type;
    bit<16> reference_price_ca_level;
    bit<32> reference_price_token;
    bit<32> reference_price_amount;
}

header download_logon_record_t {
    bit<32> download_user_id;
}

header order_confirmation_message_t {
    bit<8> participant_type;
    bit<8> reserved_1;
    bit<16> competitor_period;
    bit<16> solicitor_period;
    bit<8> modified_cancelled_by;
    bit<8> second_reserved_1;
    bit<16> reason_code;
    bit<32> reserved_4;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> counter_party_broker_id;
    bit<8> third_reserved_1;
    bit<16> reserved_2;
    bit<8> closeout_flag;
    bit<8> fourth_reserved_1;
    bit<16> order_type;
    bit<64> order_number;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> total_volume_remaining;
    bit<32> volume;
    bit<32> volume_filled_today;
    bit<32> price;
    bit<32> trigger_price;
    bit<32> good_till_date;
    bit<32> entry_date_time;
    bit<32> minimum_fill_aon_volume;
    bit<32> last_modified;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<192> c_ord_filler;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<16> settlement_period;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> fifth_reserved_1;
    bit<16> filler_116;
    bit<8> filler_17;
    bit<8> filler_18;
    bit<64> nnf_field;
    bit<64> mkt_replay;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> second_reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header order_modification_confirmation_message_t {
    bit<8> participant_type;
    bit<8> reserved_1;
    bit<16> competitor_period;
    bit<16> solicitor_period;
    bit<8> modified_cancelled_by;
    bit<8> second_reserved_1;
    bit<16> reason_code;
    bit<32> reserved_4;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> counter_party_broker_id;
    bit<8> third_reserved_1;
    bit<16> reserved_2;
    bit<8> closeout_flag;
    bit<8> fourth_reserved_1;
    bit<16> order_type;
    bit<64> order_number;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> total_volume_remaining;
    bit<32> volume;
    bit<32> volume_filled_today;
    bit<32> price;
    bit<32> trigger_price;
    bit<32> good_till_date;
    bit<32> entry_date_time;
    bit<32> minimum_fill_aon_volume;
    bit<32> last_modified;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<192> c_ord_filler;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<16> settlement_period;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> fifth_reserved_1;
    bit<16> filler_116;
    bit<8> filler_17;
    bit<8> filler_18;
    bit<64> nnf_field;
    bit<64> mkt_replay;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> second_reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header order_response_message_t {
    bit<8> participant_type;
    bit<8> reserved_1;
    bit<16> competitor_period;
    bit<16> solicitor_period;
    bit<8> modified_cancelled_by;
    bit<8> second_reserved_1;
    bit<16> reason_code;
    bit<32> reserved_4;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> counter_party_broker_id;
    bit<8> third_reserved_1;
    bit<16> reserved_2;
    bit<8> closeout_flag;
    bit<8> fourth_reserved_1;
    bit<16> order_type;
    bit<64> order_number;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> total_volume_remaining;
    bit<32> volume;
    bit<32> volume_filled_today;
    bit<32> price;
    bit<32> trigger_price;
    bit<32> good_till_date;
    bit<32> entry_date_time;
    bit<32> minimum_fill_aon_volume;
    bit<32> last_modified;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<192> c_ord_filler;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<16> settlement_period;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> fifth_reserved_1;
    bit<16> filler_116;
    bit<8> filler_17;
    bit<8> filler_18;
    bit<64> nnf_field;
    bit<64> mkt_replay;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> second_reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header spread_order_response_message_t {
    bit<8> participant_type_1;
    bit<8> filler_1;
    bit<16> competitor_period_1;
    bit<16> solicitor_period_1;
    bit<8> mod_cxl_by_1;
    bit<8> filler_9;
    bit<16> reason_code_1;
    bit<16> start_alpha_1;
    bit<16> end_alpha_1;
    bit<32> token_1;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> op_broker_id_1;
    bit<8> fillerx_1;
    bit<24> filler_options_1;
    bit<8> fillery_1;
    bit<16> order_type_1;
    bit<64> order_number_1;
    bit<80> account_number_1;
    bit<16> book_type_1;
    bit<16> buy_sell_1;
    bit<32> disclosed_vol_1;
    bit<32> disclosed_vol_remaining_1;
    bit<32> total_vol_remaining_1;
    bit<32> volume_1;
    bit<32> volume_filled_today_1;
    bit<32> price_1;
    bit<32> trigger_price_1;
    bit<32> good_till_date_1;
    bit<32> entry_date_time_1;
    bit<32> min_fill_aon_1;
    bit<32> last_modified_1;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id_1;
    bit<32> trader_id_1;
    bit<40> broker_id_1;
    bit<192> c_ord_filler;
    bit<8> open_close_1;
    bit<96> settlor_1;
    bit<16> pro_client_1;
    bit<16> settlement_period_1;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> reserved_1;
    bit<16> filler_116;
    bit<8> filler_17;
    bit<8> filler_18;
    bit<64> nnf_field;
    bit<64> mkt_replay;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
    bit<32> price_diff;
}

header spread_order_response_message_ms_spd_leg_info_t {
    bit<32> token_2;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> op_broker_id_2;
    bit<8> fillerx_2;
    bit<16> order_type_2;
    bit<16> buy_sell_2;
    bit<32> disclosed_vol_2;
    bit<32> disclosed_vol_remaining_2;
    bit<32> total_vol_remaining_2;
    bit<32> volume_2;
    bit<32> volume_filled_today_2;
    bit<32> price_2;
    bit<32> trigger_price_2;
    bit<32> min_fill_aon_2;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<8> open_close_2;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> reserved_1;
    bit<8> filler_y;
}

header trade_confirmation_message_t {
    bit<64> response_order_number;
    bit<40> broker_id;
    bit<8> reserved_1;
    bit<32> trader_number;
    bit<80> account_number;
    bit<16> buy_sell_indicator;
    bit<32> original_volume;
    bit<32> disclosed_volume;
    bit<32> remaining_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> price;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<32> good_till_date;
    bit<32> fill_number;
    bit<32> fill_quantity;
    bit<32> fill_price;
    bit<32> volume_filled_today;
    bit<16> activity_type;
    bit<32> activity_time;
    bit<64> counter_trader_order_number;
    bit<40> counter_broker_id;
    bit<8> second_reserved_1;
    bit<32> token;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<8> open_close;
    bit<8> old_open_close;
    bit<8> trade_book_type;
    bit<8> third_reserved_1;
    bit<32> reserved_4;
    bit<80> old_account_number;
    bit<96> participant;
    bit<96> old_participant;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> fourth_reserved_1;
    bit<8> fifth_reserved_1;
    bit<8> sixth_reserved_1;
    bit<80> pan;
    bit<80> old_pan;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header user_order_limit_update_message_t {
    bit<40> broker_id;
    bit<16> branch_id;
    bit<200> user_name;
    bit<32> user_id;
    bit<16> user_type;
}

header user_order_limit_update_message_instrument_user_t {
    bit<64> branch_buy_value_limit;
    bit<64> branch_sell_value_limit;
    bit<64> branch_used_buy_value_limit;
    bit<64> branch_used_sell_value_limit;
    bit<64> user_order_buy_value_limit;
    bit<64> user_order_sell_value_limit;
    bit<64> user_order_used_buy_value_limit;
    bit<64> user_order_used_sell_value_limit;
}

header dealer_limit_update_message_t {
    bit<40> broker_id;
    bit<32> user_id;
    bit<64> ord_qty_buff;
    bit<64> ord_val_buff;
}

header spread_order_limit_update_message_t {
    bit<40> broker_id;
    bit<32> user_id;
    bit<64> spd_ord_qty_buff;
    bit<64> spd_ord_val_buff;
}

header control_message_to_trader_message_t {
    bit<32> trader_id;
    bit<24> action_code;
    bit<8> reserved_1;
    bit<16> broad_cast_message_length;
    bit<1912> broad_cast_message;
}

header market_statistics_report_message_t {
    bit<8> message_type;
}

header report_header_body_t {
    bit<8> org_scope;
    bit<32> report_date;
    bit<16> user_type;
    bit<40> broker_id;
    bit<200> firm_name;
    bit<32> trader_number;
    bit<208> trader_name;
}

header report_statistics_body_t {
    bit<8> reserved_1;
    bit<16> number_of_records;
}

header report_statistics_body_mkt_stats_data_t {
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<16> market_type;
    bit<32> open_price;
    bit<32> high_price;
    bit<32> low_price;
    bit<32> closing_price;
    bit<64> total_quantity_traded_long;
    bit<64> total_value_traded;
    bit<32> previous_close_price;
    bit<64> open_interest_long;
    bit<64> chg_open_interest;
    bit<32> indicator;
}

header report_trailer_body_t {
    bit<32> number_of_packets;
    bit<8> reserved_1;
}

header enhanced_market_statistics_report_message_t {
    bit<8> message_type;
    bit<8> reserved_1;
    bit<16> number_of_records;
}

header enhanced_market_statistics_report_message_enhncd_mkt_stats_data_t {
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<16> market_type;
    bit<32> open_price;
    bit<32> high_price;
    bit<32> low_price;
    bit<32> closing_price;
    bit<32> total_quantity_traded_short;
    bit<64> total_value_traded;
    bit<32> previous_close_price;
    bit<64> open_interest_long;
    bit<64> chg_open_interest;
    bit<32> indicator;
}

header market_index_report_message_t {
    bit<8> message_type;
    bit<120> index_name;
    bit<16> market_opening_index;
    bit<16> market_high_index;
    bit<16> market_low_index;
    bit<16> market_closing_index;
    bit<16> market_start_index;
}

header industry_index_report_message_t {
    bit<8> message_type;
    bit<8> reserved_1;
    bit<16> number_of_industry_records;
}

header industry_index_report_message_industry_index_t {
    bit<120> industry_name;
    bit<32> opening;
    bit<32> high;
    bit<32> low;
    bit<32> closing;
    bit<32> start;
}

header sector_index_report_message_t {
    bit<8> message_type;
    bit<120> industry_name;
    bit<16> number_of_industry_records;
}

header sector_index_report_message_index_data_t {
    bit<120> sector_name;
    bit<32> index_value;
}

header spread_bhavcopy_message_t {
    bit<8> message_type;
}

header spread_report_header_body_t {
    bit<8> org_scope;
    bit<32> report_date;
    bit<16> user_type;
    bit<40> broker_number;
    bit<200> broker_name;
    bit<32> trader_number;
    bit<208> trader_name;
}

header spread_report_statistics_body_t {
    bit<8> reserved_1;
    bit<16> no_of_records;
}

header spread_report_statistics_body_spd_stats_data_t {
    bit<16> market_type;
    bit<48> instrumentname_1;
    bit<80> symbol_1;
    bit<32> expirydate_1;
    bit<32> strikeprice_1;
    bit<16> optiontype_1;
    bit<16> calevel_1;
    bit<48> instrumentname_2;
    bit<80> symbol_2;
    bit<32> expirydate_2;
    bit<32> strikeprice_2;
    bit<16> optiontype_2;
    bit<16> calevel_2;
    bit<32> openpd;
    bit<32> hipd;
    bit<32> lowpd;
    bit<32> lasttradedpd;
    bit<32> noofcontractstraded;
}

header global_indices_message_t {
    bit<32> token;
    bit<400> name;
    bit<32> open;
    bit<32> high;
    bit<32> low;
    bit<32> last;
    bit<32> close;
    bit<32> prev_close;
    bit<32> life_high;
    bit<32> life_low;
    bit<32> filler_4;
    bit<32> filler_2;
    bit<32> filler_3;
}

header global_contracts_message_t {
    bit<32> token;
    bit<128> nse_symbol;
    bit<48> instrument_name;
    bit<16> exp_day;
    bit<16> exp_month;
    bit<16> exp_year;
    bit<16> option_type;
    bit<32> strike_price;
    bit<32> bid_price;
    bit<32> ask_price;
    bit<64> bid_size;
    bit<64> ask_size;
    bit<32> open;
    bit<32> high;
    bit<32> low;
    bit<32> last;
    bit<32> close;
    bit<32> prev_close;
    bit<32> limit_high;
    bit<32> limit_low;
    bit<64> total_trades;
    bit<64> open_interest_double;
    bit<32> filler_4;
    bit<32> filler_2;
    bit<32> filler_3;
}

header box_sign_on_request_out_message_t {
    bit<16> box_id;
    bit<80> reserved_10;
}

header contingency_broadcast_message_t {
    bit<16> stream_number;
    bit<16> outage_status;
    bit<1600> reserved_200;
}

header collateral_user_status_change_response_message_t {
    bit<32> user_id;
    bit<8> col_user_bit;
    bit<8> reserved_1;
}

header user_trade_modify_cancel_status_change_response_message_t {
    bit<32> user_id;
    bit<8> trd_mod_cxl_bit;
    bit<8> reserved_1;
}

header user_address_unlock_confirm_message_t {
    bit<32> user_id;
    bit<288> reserved_36;
}

header user_address_unlock_approve_message_t {
    bit<32> user_id;
    bit<288> reserved_36;
}

header giveup_confirmation_message_t {
    bit<16> reason_code;
    bit<64> order_number;
    bit<32> fill_number;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<32> fill_volume;
    bit<32> fill_price;
    bit<40> broker_id;
    bit<8> filler;
    bit<16> buy_sell;
    bit<16> book_type;
    bit<32> last_modified_date_time;
    bit<8> initiated_by_control;
    bit<8> open_close;
    bit<8> reserved_1;
    bit<96> participant;
    bit<8> giveup_flag;
    bit<8> deleted;
}

header order_entry_body_t {
    bit<8> participant_type;
    bit<8> reserved_1;
    bit<16> competitor_period;
    bit<16> solicitor_period;
    bit<8> modified_cancelled_by;
    bit<8> second_reserved_1;
    bit<16> reason_code;
    bit<32> reserved_4;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> counter_party_broker_id;
    bit<8> third_reserved_1;
    bit<16> reserved_2;
    bit<8> closeout_flag;
    bit<8> fourth_reserved_1;
    bit<16> order_type;
    bit<64> order_number;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> total_volume_remaining;
    bit<32> volume;
    bit<32> volume_filled_today;
    bit<32> price;
    bit<32> trigger_price;
    bit<32> good_till_date;
    bit<32> entry_date_time;
    bit<32> minimum_fill_aon_volume;
    bit<32> last_modified;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<192> c_ord_filler;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<16> settlement_period;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> fifth_reserved_1;
    bit<16> filler_116;
    bit<8> filler_17;
    bit<8> filler_18;
    bit<64> nnf_field;
    bit<64> mkt_replay;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> second_reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header spread_order_body_t {
    bit<8> participant_type_1;
    bit<8> filler_1;
    bit<16> competitor_period_1;
    bit<16> solicitor_period_1;
    bit<8> mod_cxl_by_1;
    bit<8> filler_9;
    bit<16> reason_code_1;
    bit<16> start_alpha_1;
    bit<16> end_alpha_1;
    bit<32> token_1;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> op_broker_id_1;
    bit<8> fillerx_1;
    bit<24> filler_options_1;
    bit<8> fillery_1;
    bit<16> order_type_1;
    bit<64> order_number_1;
    bit<80> account_number_1;
    bit<16> book_type_1;
    bit<16> buy_sell_1;
    bit<32> disclosed_vol_1;
    bit<32> disclosed_vol_remaining_1;
    bit<32> total_vol_remaining_1;
    bit<32> volume_1;
    bit<32> volume_filled_today_1;
    bit<32> price_1;
    bit<32> trigger_price_1;
    bit<32> good_till_date_1;
    bit<32> entry_date_time_1;
    bit<32> min_fill_aon_1;
    bit<32> last_modified_1;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id_1;
    bit<32> trader_id_1;
    bit<40> broker_id_1;
    bit<192> c_ord_filler;
    bit<8> open_close_1;
    bit<96> settlor_1;
    bit<16> pro_client_1;
    bit<16> settlement_period_1;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> reserved_1;
    bit<16> filler_116;
    bit<8> filler_17;
    bit<8> filler_18;
    bit<64> nnf_field;
    bit<64> mkt_replay;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
    bit<32> price_diff;
}

header spread_order_body_ms_spd_leg_info_t {
    bit<32> token_2;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<40> op_broker_id_2;
    bit<8> fillerx_2;
    bit<16> order_type_2;
    bit<16> buy_sell_2;
    bit<32> disclosed_vol_2;
    bit<32> disclosed_vol_remaining_2;
    bit<32> total_vol_remaining_2;
    bit<32> volume_2;
    bit<32> volume_filled_today_2;
    bit<32> price_2;
    bit<32> trigger_price_2;
    bit<32> min_fill_aon_2;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<8> open_close_2;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> reserved_1;
    bit<8> filler_y;
}

header exchange_portfolio_response_message_t {
    bit<16> no_of_records;
    bit<8> more_records;
    bit<8> filler;
}

header exchange_portfolio_response_message_portfolio_data_t {
    bit<80> portfolio;
    bit<32> token;
    bit<32> last_update_dt_time;
    bit<8> delete_flag;
}

header error_response_message_t {
    bit<112> key_;
    bit<1024> error_message;
}

header branch_order_value_limit_update_response_message_t {
    bit<40> broker_id;
    bit<200> reserved_25;
    bit<16> branch_id;
}

header branch_order_value_limit_update_response_message_branch_limits_t {
    bit<64> branch_buy_value_limit;
    bit<64> branch_sell_value_limit;
    bit<128> reserved_16;
}

header reset_user_password_response_message_t {
    bit<32> user_id;
    bit<112> reserved_14;
}

header trade_inquiry_message_t {
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<16> ca_level;
    bit<32> fill_number;
    bit<32> fill_quantity;
    bit<32> fill_price;
    bit<8> mkt_type;
    bit<8> buy_open_close;
    bit<32> reserved_4;
    bit<40> buy_broker_id;
    bit<40> sell_broker_id;
    bit<32> trader_id;
    bit<8> requested_by;
    bit<8> sell_open_close;
    bit<80> buy_account_number;
    bit<80> sell_account_number;
    bit<192> reserved_24;
    bit<16> reserved_2;
    bit<16> second_reserved_2;
    bit<80> buy_pan;
    bit<80> sell_pan;
    bit<480> reserved_60;
}

header box_sign_off_message_t {
    bit<16> box_id;
}

header server_session_packet_t {
    bit<128> checksum;
}

header trimmed_message_t {
    bit<16> transaction_code;
}

header board_lot_in_trimmed_message_t {
    bit<32> user_id;
    bit<16> reason_code;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> volume;
    bit<32> price;
    bit<32> good_till_date;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> reserved_1;
    bit<32> filler_4;
    bit<64> nnf_field;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<256> reserved_32;
}

header order_modify_cancel_trimmed_message_t {
    bit<32> user_id;
    bit<8> modified_cancelled_by;
    bit<8> reserved_1;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<64> order_number;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> total_volume_remaining;
    bit<32> volume;
    bit<32> volume_filled_today;
    bit<32> price;
    bit<32> good_till_date;
    bit<32> entry_date_time;
    bit<32> last_modified;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> second_reserved_1;
    bit<32> filler_4;
    bit<64> nnf_field;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<64> last_activity_reference;
    bit<192> reserved_24;
}

header order_confirmation_trimmed_message_t {
    bit<32> log_time;
    bit<32> user_id;
    bit<16> error_code;
    bit<64> timestamp_1_long_long;
    bit<8> timestamp_2_char;
    bit<8> modified_cancelled_by;
    bit<16> reason_code;
    bit<32> token_no;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<8> closeout_flag;
    bit<8> reserved_1;
    bit<64> order_number;
    bit<80> account_number;
    bit<16> book_type;
    bit<16> buy_sell_indicator;
    bit<32> disclosed_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> total_volume_remaining;
    bit<32> volume;
    bit<32> volume_filled_today;
    bit<32> price;
    bit<32> good_till_date;
    bit<32> entry_date_time;
    bit<32> last_modified;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<16> branch_id;
    bit<32> trader_id;
    bit<40> broker_id;
    bit<8> open_close;
    bit<96> settlor;
    bit<16> pro_client_indicator;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<8> second_reserved_1;
    bit<32> filler_4;
    bit<64> nnf_field;
    bit<64> timestamp;
    bit<80> pan;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header trade_confirmation_trimmed_message_t {
    bit<32> log_time;
    bit<32> trader_id;
    bit<64> timestamp;
    bit<64> timestamp_1_double;
    bit<64> timestamp_2_double;
    bit<64> response_order_number;
    bit<40> broker_id;
    bit<8> reserved_1;
    bit<80> account_number;
    bit<16> buy_sell_indicator;
    bit<32> original_volume;
    bit<32> disclosed_volume;
    bit<32> remaining_volume;
    bit<32> disclosed_volume_remaining;
    bit<32> price;
    bit<1> ato;
    bit<1> market;
    bit<1> sl;
    bit<1> mit;
    bit<1> day;
    bit<1> gtc;
    bit<1> ioc;
    bit<1> aon;
    bit<1> mf;
    bit<1> matched_ind;
    bit<1> traded;
    bit<1> modified;
    bit<1> frozen;
    bit<1> order_pre_open;
    bit<2> reserved_12;
    bit<32> good_till_date;
    bit<32> fill_number;
    bit<32> fill_quantity;
    bit<32> fill_price;
    bit<32> volume_filled_today;
    bit<16> activity_type;
    bit<32> activity_time;
    bit<32> token;
    bit<48> instrument_name;
    bit<80> symbol;
    bit<32> expiry_date;
    bit<32> strike_price;
    bit<16> option_type;
    bit<8> open_close;
    bit<8> trade_book_type;
    bit<96> participant;
    bit<3> reserved_68;
    bit<1> stpc;
    bit<2> reserved_34;
    bit<1> col;
    bit<1> boc;
    bit<80> pan;
    bit<8> second_reserved_1;
    bit<32> algo_id;
    bit<16> reserved_2;
    bit<64> last_activity_reference;
    bit<416> reserved_52;
}

header quick_acknowledgement_message_t {
    bit<32> trader_id;
    bit<64> timestamp;
    bit<32> reference_long;
    bit<16> error_code;
    bit<16> message_length;
}

header server_full_message_t {
    bit<16> transaction_code;
    bit<32> log_time;
    bit<16> alpha_char;
    bit<32> trader_id;
    bit<16> error_code;
    bit<64> header_timestamp;
    bit<64> time_stamp_1;
    bit<64> time_stamp_2;
    bit<16> message_length;
}

struct metadata_t {
    bit<1> dispatched;
    bit<16> security_master_change_message_st_sec_eligibility_per_mkt_remaining;
    bit<16> security_status_change_message_token_and_eligibility_remaining;
    bit<16> download_index_download_index_details_remaining;
    bit<16> download_index_map_bcast_index_map_details_remaining;
    bit<16> download_reference_price_reference_price_record_remaining;
    bit<16> spread_order_response_message_ms_spd_leg_info_remaining;
    bit<16> user_order_limit_update_message_instrument_user_remaining;
    bit<16> report_statistics_body_mkt_stats_data_remaining;
    bit<16> enhanced_market_statistics_report_message_enhncd_mkt_stats_data_remaining;
    bit<16> industry_index_report_message_industry_index_remaining;
    bit<16> sector_index_report_message_index_data_remaining;
    bit<16> spread_report_statistics_body_spd_stats_data_remaining;
    bit<16> spread_order_body_ms_spd_leg_info_remaining;
    bit<16> exchange_portfolio_response_message_portfolio_data_remaining;
    bit<16> branch_order_value_limit_update_response_message_branch_limits_remaining;
}

struct headers_t {
    packet_header_t packet_header;
    server_registration_packet_t server_registration_packet;
    sign_on_request_out_message_t sign_on_request_out_message;
    sign_off_request_out_message_t sign_off_request_out_message;
    system_information_out_message_t system_information_out_message;
    gateway_router_response_message_t gateway_router_response_message;
    existing_encryption_tail_t existing_encryption_tail;
    new_encryption_tail_t new_encryption_tail;
    update_local_database_header_message_t update_local_database_header_message;
    update_local_database_trailer_message_t update_local_database_trailer_message;
    update_local_database_data_message_t update_local_database_data_message;
    security_master_change_message_t security_master_change_message;
    security_master_change_message_st_sec_eligibility_per_mkt_t security_master_change_message_st_sec_eligibility_per_mkt[MAX_MESSAGES];
    participant_master_change_message_t participant_master_change_message;
    security_status_change_message_t security_status_change_message;
    security_status_change_message_token_and_eligibility_t security_status_change_message_token_and_eligibility[MAX_MESSAGES];
    instrument_master_change_message_t instrument_master_change_message;
    download_index_t download_index;
    download_index_download_index_details_t download_index_download_index_details[MAX_MESSAGES];
    download_index_map_t download_index_map;
    download_index_map_bcast_index_map_details_t download_index_map_bcast_index_map_details[MAX_MESSAGES];
    message_record_message_t message_record_message;
    broadcast_journal_vct_message_t broadcast_journal_vct_message;
    market_status_body_t market_status_body;
    download_reference_price_t download_reference_price;
    download_reference_price_reference_price_record_t download_reference_price_reference_price_record[MAX_MESSAGES];
    download_logon_record_t download_logon_record;
    order_confirmation_message_t order_confirmation_message;
    order_modification_confirmation_message_t order_modification_confirmation_message;
    order_response_message_t order_response_message;
    spread_order_response_message_t spread_order_response_message;
    spread_order_response_message_ms_spd_leg_info_t spread_order_response_message_ms_spd_leg_info[MAX_MESSAGES];
    trade_confirmation_message_t trade_confirmation_message;
    user_order_limit_update_message_t user_order_limit_update_message;
    user_order_limit_update_message_instrument_user_t user_order_limit_update_message_instrument_user[MAX_MESSAGES];
    dealer_limit_update_message_t dealer_limit_update_message;
    spread_order_limit_update_message_t spread_order_limit_update_message;
    control_message_to_trader_message_t control_message_to_trader_message;
    market_statistics_report_message_t market_statistics_report_message;
    report_header_body_t report_header_body;
    report_statistics_body_t report_statistics_body;
    report_statistics_body_mkt_stats_data_t report_statistics_body_mkt_stats_data[MAX_MESSAGES];
    report_trailer_body_t report_trailer_body;
    enhanced_market_statistics_report_message_t enhanced_market_statistics_report_message;
    enhanced_market_statistics_report_message_enhncd_mkt_stats_data_t enhanced_market_statistics_report_message_enhncd_mkt_stats_data[MAX_MESSAGES];
    market_index_report_message_t market_index_report_message;
    industry_index_report_message_t industry_index_report_message;
    industry_index_report_message_industry_index_t industry_index_report_message_industry_index[MAX_MESSAGES];
    sector_index_report_message_t sector_index_report_message;
    sector_index_report_message_index_data_t sector_index_report_message_index_data[MAX_MESSAGES];
    spread_bhavcopy_message_t spread_bhavcopy_message;
    spread_report_header_body_t spread_report_header_body;
    spread_report_statistics_body_t spread_report_statistics_body;
    spread_report_statistics_body_spd_stats_data_t spread_report_statistics_body_spd_stats_data[MAX_MESSAGES];
    global_indices_message_t global_indices_message;
    global_contracts_message_t global_contracts_message;
    box_sign_on_request_out_message_t box_sign_on_request_out_message;
    contingency_broadcast_message_t contingency_broadcast_message;
    collateral_user_status_change_response_message_t collateral_user_status_change_response_message;
    user_trade_modify_cancel_status_change_response_message_t user_trade_modify_cancel_status_change_response_message;
    user_address_unlock_confirm_message_t user_address_unlock_confirm_message;
    user_address_unlock_approve_message_t user_address_unlock_approve_message;
    giveup_confirmation_message_t giveup_confirmation_message;
    order_entry_body_t order_entry_body;
    spread_order_body_t spread_order_body;
    spread_order_body_ms_spd_leg_info_t spread_order_body_ms_spd_leg_info[MAX_MESSAGES];
    exchange_portfolio_response_message_t exchange_portfolio_response_message;
    exchange_portfolio_response_message_portfolio_data_t exchange_portfolio_response_message_portfolio_data[MAX_MESSAGES];
    error_response_message_t error_response_message;
    branch_order_value_limit_update_response_message_t branch_order_value_limit_update_response_message;
    branch_order_value_limit_update_response_message_branch_limits_t branch_order_value_limit_update_response_message_branch_limits[MAX_MESSAGES];
    reset_user_password_response_message_t reset_user_password_response_message;
    trade_inquiry_message_t trade_inquiry_message;
    box_sign_off_message_t box_sign_off_message;
    server_session_packet_t server_session_packet;
    trimmed_message_t trimmed_message;
    board_lot_in_trimmed_message_t board_lot_in_trimmed_message;
    order_modify_cancel_trimmed_message_t order_modify_cancel_trimmed_message;
    order_confirmation_trimmed_message_t order_confirmation_trimmed_message;
    trade_confirmation_trimmed_message_t trade_confirmation_trimmed_message;
    quick_acknowledgement_message_t quick_acknowledgement_message;
    server_full_message_t server_full_message;
}

parser NsefoOrderentryServerParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.packet_header);
        transition select(packet.lookahead<bit<144>>()[15:0]) {
            16w23009: parse_server_registration_packet;
            default: parse_server_session_packet;
        }
    }

    state parse_server_registration_packet {
        packet.extract(hdr.server_registration_packet);
        meta.dispatched = 1;
        transition select(hdr.server_registration_packet.transaction_code) {
            16w2301: parse_sign_on_request_out_message;
            16w5585: parse_sign_on_request_out_message;
            16w2321: parse_sign_off_request_out_message;
            16w1601: parse_system_information_out_message;
            16w7321: parse_system_information_out_message;
            16w2401: parse_gateway_router_response_message;
            16w7307: parse_update_local_database_header_message;
            16w7308: parse_update_local_database_trailer_message;
            16w7304: parse_update_local_database_data_message;
            16w7011: parse_header_record_message;
            16w7021: parse_message_record_message;
            16w7031: parse_trailer_record_message;
            16w2073: parse_order_confirmation_message;
            16w2074: parse_order_modification_confirmation_message;
            16w2012: parse_order_response_message;
            16w2042: parse_order_response_message;
            16w2072: parse_order_response_message;
            16w2170: parse_order_response_message;
            16w2231: parse_order_response_message;
            16w9002: parse_order_response_message;
            16w2008: parse_order_response_message;
            16w2009: parse_order_response_message;
            16w2076: parse_order_response_message;
            16w2124: parse_spread_order_response_message;
            16w2125: parse_spread_order_response_message;
            16w2126: parse_spread_order_response_message;
            16w2127: parse_spread_order_response_message;
            16w2130: parse_spread_order_response_message;
            16w2131: parse_spread_order_response_message;
            16w2132: parse_spread_order_response_message;
            16w2133: parse_spread_order_response_message;
            16w2136: parse_spread_order_response_message;
            16w2154: parse_spread_order_response_message;
            16w2155: parse_spread_order_response_message;
            16w2156: parse_spread_order_response_message;
            16w9004: parse_spread_order_response_message;
            16w2222: parse_trade_confirmation_message;
            16w2212: parse_trade_confirmation_message;
            16w2282: parse_trade_confirmation_message;
            16w2286: parse_trade_confirmation_message;
            16w2287: parse_trade_confirmation_message;
            16w2288: parse_trade_confirmation_message;
            16w5731: parse_user_order_limit_update_message;
            16w5733: parse_dealer_limit_update_message;
            16w5772: parse_spread_order_limit_update_message;
            16w5295: parse_control_message_to_trader_message;
            16w1833: parse_market_statistics_report_message;
            16w11833: parse_enhanced_market_statistics_report_message;
            16w1836: parse_market_index_report_message;
            16w1837: parse_industry_index_report_message;
            16w1838: parse_sector_index_report_message;
            16w1862: parse_spread_bhavcopy_message;
            16w7732: parse_global_indices_message;
            16w7733: parse_global_contracts_message;
            16w23009: parse_secure_box_registration_response_out_message;
            16w23001: parse_box_sign_on_request_out_message;
            16w5294: parse_contingency_broadcast_message;
            16w5745: parse_collateral_user_status_change_response_message;
            16w5739: parse_user_trade_modify_cancel_status_change_response_message;
            16w5428: parse_user_address_unlock_confirm_message;
            16w5483: parse_user_address_unlock_approve_message;
            16w5484: parse_user_address_unlock_approve_message;
            16w4506: parse_giveup_confirmation_message;
            16w4507: parse_giveup_confirmation_message;
            16w2075: parse_order_cancellation_confirmation_message;
            16w1776: parse_exchange_portfolio_response_message;
            16w2302: parse_error_response_message;
            16w5717: parse_branch_order_value_limit_update_response_message;
            16w5741: parse_reset_user_password_response_message;
            16w2322: parse_invalid_message_length_response_message;
            16w5441: parse_trade_inquiry_message;
            16w2223: parse_trade_inquiry_message;
            16w23506: parse_heartbeat_message;
            16w20322: parse_box_sign_off_message;
            default: accept;
        }
    }

    state parse_sign_on_request_out_message {
        packet.extract(hdr.sign_on_request_out_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_sign_off_request_out_message {
        packet.extract(hdr.sign_off_request_out_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_system_information_out_message {
        packet.extract(hdr.system_information_out_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_gateway_router_response_message {
        packet.extract(hdr.gateway_router_response_message);
        meta.dispatched = 1;
        transition select(hdr.server_registration_packet.message_length) {
            16w124: parse_existing_encryption_tail;
            16w136: parse_new_encryption_tail;
            default: accept;
        }
    }

    state parse_existing_encryption_tail {
        packet.extract(hdr.existing_encryption_tail);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_new_encryption_tail {
        packet.extract(hdr.new_encryption_tail);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_update_local_database_header_message {
        packet.extract(hdr.update_local_database_header_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_update_local_database_trailer_message {
        packet.extract(hdr.update_local_database_trailer_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_update_local_database_data_message {
        packet.extract(hdr.update_local_database_data_message);
        meta.dispatched = 1;
        transition select(hdr.update_local_database_data_message.inner_transaction_code) {
            16w7305: parse_security_master_change_message;
            16w7306: parse_participant_master_change_message;
            16w7320: parse_security_status_change_message;
            16w7324: parse_instrument_master_change_message;
            16w7325: parse_download_index;
            16w7326: parse_download_index_map;
            default: parse_local_database_record_bytes;
        }
    }

    state parse_security_master_change_message {
        packet.extract(hdr.security_master_change_message);
        meta.dispatched = 1;
        meta.security_master_change_message_st_sec_eligibility_per_mkt_remaining = 16w4;
        transition parse_security_master_change_message_st_sec_eligibility_per_mkt;
    }

    state parse_security_master_change_message_st_sec_eligibility_per_mkt {
        packet.extract(hdr.security_master_change_message_st_sec_eligibility_per_mkt.next);
        meta.security_master_change_message_st_sec_eligibility_per_mkt_remaining = meta.security_master_change_message_st_sec_eligibility_per_mkt_remaining - 1;
        transition select(meta.security_master_change_message_st_sec_eligibility_per_mkt_remaining) {
            16w0: accept;
            default: parse_security_master_change_message_st_sec_eligibility_per_mkt;
        }
    }

    state parse_participant_master_change_message {
        packet.extract(hdr.participant_master_change_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_security_status_change_message {
        packet.extract(hdr.security_status_change_message);
        meta.dispatched = 1;
        meta.security_status_change_message_token_and_eligibility_remaining = 16w35;
        transition parse_security_status_change_message_token_and_eligibility;
    }

    state parse_security_status_change_message_token_and_eligibility {
        packet.extract(hdr.security_status_change_message_token_and_eligibility.next);
        meta.security_status_change_message_token_and_eligibility_remaining = meta.security_status_change_message_token_and_eligibility_remaining - 1;
        transition select(meta.security_status_change_message_token_and_eligibility_remaining) {
            16w0: accept;
            default: parse_security_status_change_message_token_and_eligibility;
        }
    }

    state parse_instrument_master_change_message {
        packet.extract(hdr.instrument_master_change_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_download_index {
        packet.extract(hdr.download_index);
        meta.dispatched = 1;
        meta.download_index_download_index_details_remaining = 16w17;
        transition parse_download_index_download_index_details;
    }

    state parse_download_index_download_index_details {
        packet.extract(hdr.download_index_download_index_details.next);
        meta.download_index_download_index_details_remaining = meta.download_index_download_index_details_remaining - 1;
        transition select(meta.download_index_download_index_details_remaining) {
            16w0: accept;
            default: parse_download_index_download_index_details;
        }
    }

    state parse_download_index_map {
        packet.extract(hdr.download_index_map);
        meta.dispatched = 1;
        meta.download_index_map_bcast_index_map_details_remaining = 16w10;
        transition parse_download_index_map_bcast_index_map_details;
    }

    state parse_download_index_map_bcast_index_map_details {
        packet.extract(hdr.download_index_map_bcast_index_map_details.next);
        meta.download_index_map_bcast_index_map_details_remaining = meta.download_index_map_bcast_index_map_details_remaining - 1;
        transition select(meta.download_index_map_bcast_index_map_details_remaining) {
            16w0: accept;
            default: parse_download_index_map_bcast_index_map_details;
        }
    }

    state parse_local_database_record_bytes {
        transition accept;
    }

    state parse_header_record_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_message_record_message {
        packet.extract(hdr.message_record_message);
        meta.dispatched = 1;
        transition select(hdr.message_record_message.inner_transaction_code) {
            16w6501: parse_broadcast_journal_vct_message;
            16w6511: parse_market_status_body;
            16w6521: parse_market_status_body;
            16w6531: parse_market_status_body;
            16w6571: parse_market_status_body;
            16w7338: parse_download_reference_price;
            16w2301: parse_download_logon_record;
            16w2321: parse_download_logon_record;
            default: parse_download_record_bytes;
        }
    }

    state parse_broadcast_journal_vct_message {
        packet.extract(hdr.broadcast_journal_vct_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_market_status_body {
        packet.extract(hdr.market_status_body);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_download_reference_price {
        packet.extract(hdr.download_reference_price);
        meta.dispatched = 1;
        meta.download_reference_price_reference_price_record_remaining = hdr.download_reference_price.reference_price_records;
        transition select(meta.download_reference_price_reference_price_record_remaining) {
            16w0: accept;
            default: parse_download_reference_price_reference_price_record;
        }
    }

    state parse_download_reference_price_reference_price_record {
        packet.extract(hdr.download_reference_price_reference_price_record.next);
        meta.download_reference_price_reference_price_record_remaining = meta.download_reference_price_reference_price_record_remaining - 1;
        transition select(meta.download_reference_price_reference_price_record_remaining) {
            16w0: accept;
            default: parse_download_reference_price_reference_price_record;
        }
    }

    state parse_download_logon_record {
        packet.extract(hdr.download_logon_record);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_download_record_bytes {
        transition accept;
    }

    state parse_trailer_record_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_confirmation_message {
        packet.extract(hdr.order_confirmation_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_modification_confirmation_message {
        packet.extract(hdr.order_modification_confirmation_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_response_message {
        packet.extract(hdr.order_response_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_order_response_message {
        packet.extract(hdr.spread_order_response_message);
        meta.dispatched = 1;
        meta.spread_order_response_message_ms_spd_leg_info_remaining = 16w2;
        transition parse_spread_order_response_message_ms_spd_leg_info;
    }

    state parse_spread_order_response_message_ms_spd_leg_info {
        packet.extract(hdr.spread_order_response_message_ms_spd_leg_info.next);
        meta.spread_order_response_message_ms_spd_leg_info_remaining = meta.spread_order_response_message_ms_spd_leg_info_remaining - 1;
        transition select(meta.spread_order_response_message_ms_spd_leg_info_remaining) {
            16w0: accept;
            default: parse_spread_order_response_message_ms_spd_leg_info;
        }
    }

    state parse_trade_confirmation_message {
        packet.extract(hdr.trade_confirmation_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_user_order_limit_update_message {
        packet.extract(hdr.user_order_limit_update_message);
        meta.dispatched = 1;
        meta.user_order_limit_update_message_instrument_user_remaining = 16w2;
        transition parse_user_order_limit_update_message_instrument_user;
    }

    state parse_user_order_limit_update_message_instrument_user {
        packet.extract(hdr.user_order_limit_update_message_instrument_user.next);
        meta.user_order_limit_update_message_instrument_user_remaining = meta.user_order_limit_update_message_instrument_user_remaining - 1;
        transition select(meta.user_order_limit_update_message_instrument_user_remaining) {
            16w0: accept;
            default: parse_user_order_limit_update_message_instrument_user;
        }
    }

    state parse_dealer_limit_update_message {
        packet.extract(hdr.dealer_limit_update_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_order_limit_update_message {
        packet.extract(hdr.spread_order_limit_update_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_control_message_to_trader_message {
        packet.extract(hdr.control_message_to_trader_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_market_statistics_report_message {
        packet.extract(hdr.market_statistics_report_message);
        meta.dispatched = 1;
        transition select(hdr.market_statistics_report_message.message_type) {
            8w0x48: parse_report_header_body;
            8w0x58: parse_report_header_body;
            8w0x4c: parse_report_header_body;
            8w0x52: parse_report_statistics_body;
            8w0x59: parse_report_statistics_body;
            8w0x4d: parse_report_statistics_body;
            8w0x54: parse_report_trailer_body;
            8w0x5a: parse_report_trailer_body;
            8w0x4e: parse_report_trailer_body;
            default: accept;
        }
    }

    state parse_report_header_body {
        packet.extract(hdr.report_header_body);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_report_statistics_body {
        packet.extract(hdr.report_statistics_body);
        meta.dispatched = 1;
        meta.report_statistics_body_mkt_stats_data_remaining = 16w4;
        transition parse_report_statistics_body_mkt_stats_data;
    }

    state parse_report_statistics_body_mkt_stats_data {
        packet.extract(hdr.report_statistics_body_mkt_stats_data.next);
        meta.report_statistics_body_mkt_stats_data_remaining = meta.report_statistics_body_mkt_stats_data_remaining - 1;
        transition select(meta.report_statistics_body_mkt_stats_data_remaining) {
            16w0: accept;
            default: parse_report_statistics_body_mkt_stats_data;
        }
    }

    state parse_report_trailer_body {
        packet.extract(hdr.report_trailer_body);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_enhanced_market_statistics_report_message {
        packet.extract(hdr.enhanced_market_statistics_report_message);
        meta.dispatched = 1;
        meta.enhanced_market_statistics_report_message_enhncd_mkt_stats_data_remaining = 16w4;
        transition parse_enhanced_market_statistics_report_message_enhncd_mkt_stats_data;
    }

    state parse_enhanced_market_statistics_report_message_enhncd_mkt_stats_data {
        packet.extract(hdr.enhanced_market_statistics_report_message_enhncd_mkt_stats_data.next);
        meta.enhanced_market_statistics_report_message_enhncd_mkt_stats_data_remaining = meta.enhanced_market_statistics_report_message_enhncd_mkt_stats_data_remaining - 1;
        transition select(meta.enhanced_market_statistics_report_message_enhncd_mkt_stats_data_remaining) {
            16w0: accept;
            default: parse_enhanced_market_statistics_report_message_enhncd_mkt_stats_data;
        }
    }

    state parse_market_index_report_message {
        packet.extract(hdr.market_index_report_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_industry_index_report_message {
        packet.extract(hdr.industry_index_report_message);
        meta.dispatched = 1;
        meta.industry_index_report_message_industry_index_remaining = 16w10;
        transition parse_industry_index_report_message_industry_index;
    }

    state parse_industry_index_report_message_industry_index {
        packet.extract(hdr.industry_index_report_message_industry_index.next);
        meta.industry_index_report_message_industry_index_remaining = meta.industry_index_report_message_industry_index_remaining - 1;
        transition select(meta.industry_index_report_message_industry_index_remaining) {
            16w0: accept;
            default: parse_industry_index_report_message_industry_index;
        }
    }

    state parse_sector_index_report_message {
        packet.extract(hdr.sector_index_report_message);
        meta.dispatched = 1;
        meta.sector_index_report_message_index_data_remaining = 16w10;
        transition parse_sector_index_report_message_index_data;
    }

    state parse_sector_index_report_message_index_data {
        packet.extract(hdr.sector_index_report_message_index_data.next);
        meta.sector_index_report_message_index_data_remaining = meta.sector_index_report_message_index_data_remaining - 1;
        transition select(meta.sector_index_report_message_index_data_remaining) {
            16w0: accept;
            default: parse_sector_index_report_message_index_data;
        }
    }

    state parse_spread_bhavcopy_message {
        packet.extract(hdr.spread_bhavcopy_message);
        meta.dispatched = 1;
        transition select(hdr.spread_bhavcopy_message.message_type) {
            8w0x48: parse_spread_report_header_body;
            8w0x58: parse_spread_report_header_body;
            8w0x4c: parse_spread_report_header_body;
            8w0x52: parse_spread_report_statistics_body;
            8w0x59: parse_spread_report_statistics_body;
            8w0x4d: parse_spread_report_statistics_body;
            8w0x54: parse_report_trailer_body;
            8w0x5a: parse_report_trailer_body;
            8w0x4e: parse_report_trailer_body;
            default: accept;
        }
    }

    state parse_spread_report_header_body {
        packet.extract(hdr.spread_report_header_body);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_report_statistics_body {
        packet.extract(hdr.spread_report_statistics_body);
        meta.dispatched = 1;
        meta.spread_report_statistics_body_spd_stats_data_remaining = 16w3;
        transition parse_spread_report_statistics_body_spd_stats_data;
    }

    state parse_spread_report_statistics_body_spd_stats_data {
        packet.extract(hdr.spread_report_statistics_body_spd_stats_data.next);
        meta.spread_report_statistics_body_spd_stats_data_remaining = meta.spread_report_statistics_body_spd_stats_data_remaining - 1;
        transition select(meta.spread_report_statistics_body_spd_stats_data_remaining) {
            16w0: accept;
            default: parse_spread_report_statistics_body_spd_stats_data;
        }
    }

    state parse_global_indices_message {
        packet.extract(hdr.global_indices_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_global_contracts_message {
        packet.extract(hdr.global_contracts_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_secure_box_registration_response_out_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_box_sign_on_request_out_message {
        packet.extract(hdr.box_sign_on_request_out_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_contingency_broadcast_message {
        packet.extract(hdr.contingency_broadcast_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_collateral_user_status_change_response_message {
        packet.extract(hdr.collateral_user_status_change_response_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_user_trade_modify_cancel_status_change_response_message {
        packet.extract(hdr.user_trade_modify_cancel_status_change_response_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_user_address_unlock_confirm_message {
        packet.extract(hdr.user_address_unlock_confirm_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_user_address_unlock_approve_message {
        packet.extract(hdr.user_address_unlock_approve_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_giveup_confirmation_message {
        packet.extract(hdr.giveup_confirmation_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_cancellation_confirmation_message {
        meta.dispatched = 1;
        transition select(hdr.server_registration_packet.message_length) {
            16w316: parse_order_entry_body;
            16w480: parse_spread_order_body;
            default: accept;
        }
    }

    state parse_order_entry_body {
        packet.extract(hdr.order_entry_body);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_spread_order_body {
        packet.extract(hdr.spread_order_body);
        meta.dispatched = 1;
        meta.spread_order_body_ms_spd_leg_info_remaining = 16w2;
        transition parse_spread_order_body_ms_spd_leg_info;
    }

    state parse_spread_order_body_ms_spd_leg_info {
        packet.extract(hdr.spread_order_body_ms_spd_leg_info.next);
        meta.spread_order_body_ms_spd_leg_info_remaining = meta.spread_order_body_ms_spd_leg_info_remaining - 1;
        transition select(meta.spread_order_body_ms_spd_leg_info_remaining) {
            16w0: accept;
            default: parse_spread_order_body_ms_spd_leg_info;
        }
    }

    state parse_exchange_portfolio_response_message {
        packet.extract(hdr.exchange_portfolio_response_message);
        meta.dispatched = 1;
        meta.exchange_portfolio_response_message_portfolio_data_remaining = 16w15;
        transition parse_exchange_portfolio_response_message_portfolio_data;
    }

    state parse_exchange_portfolio_response_message_portfolio_data {
        packet.extract(hdr.exchange_portfolio_response_message_portfolio_data.next);
        meta.exchange_portfolio_response_message_portfolio_data_remaining = meta.exchange_portfolio_response_message_portfolio_data_remaining - 1;
        transition select(meta.exchange_portfolio_response_message_portfolio_data_remaining) {
            16w0: accept;
            default: parse_exchange_portfolio_response_message_portfolio_data;
        }
    }

    state parse_error_response_message {
        packet.extract(hdr.error_response_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_branch_order_value_limit_update_response_message {
        packet.extract(hdr.branch_order_value_limit_update_response_message);
        meta.dispatched = 1;
        meta.branch_order_value_limit_update_response_message_branch_limits_remaining = 16w2;
        transition parse_branch_order_value_limit_update_response_message_branch_limits;
    }

    state parse_branch_order_value_limit_update_response_message_branch_limits {
        packet.extract(hdr.branch_order_value_limit_update_response_message_branch_limits.next);
        meta.branch_order_value_limit_update_response_message_branch_limits_remaining = meta.branch_order_value_limit_update_response_message_branch_limits_remaining - 1;
        transition select(meta.branch_order_value_limit_update_response_message_branch_limits_remaining) {
            16w0: accept;
            default: parse_branch_order_value_limit_update_response_message_branch_limits;
        }
    }

    state parse_reset_user_password_response_message {
        packet.extract(hdr.reset_user_password_response_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_invalid_message_length_response_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trade_inquiry_message {
        packet.extract(hdr.trade_inquiry_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_box_sign_off_message {
        packet.extract(hdr.box_sign_off_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_session_packet {
        packet.extract(hdr.server_session_packet);
        transition select(packet.lookahead<bit<16>>()) {
            16w20073: parse_trimmed_message;
            16w20074: parse_trimmed_message;
            16w20075: parse_trimmed_message;
            16w20222: parse_trimmed_message;
            16w20401: parse_trimmed_message;
            16w20403: parse_trimmed_message;
            16w20405: parse_trimmed_message;
            16w20407: parse_trimmed_message;
            16w20409: parse_trimmed_message;
            16w20411: parse_trimmed_message;
            16w20413: parse_trimmed_message;
            16w20415: parse_trimmed_message;
            16w20417: parse_trimmed_message;
            default: parse_server_full_message;
        }
    }

    state parse_trimmed_message {
        packet.extract(hdr.trimmed_message);
        meta.dispatched = 1;
        transition select(hdr.trimmed_message.transaction_code) {
            16w20000: parse_board_lot_in_trimmed_message;
            16w20400: parse_board_lot_in_trimmed_message;
            16w20040: parse_order_modify_cancel_trimmed_message;
            16w20060: parse_order_modify_cancel_trimmed_message;
            16w20070: parse_order_modify_cancel_trimmed_message;
            16w20402: parse_order_modify_cancel_trimmed_message;
            16w20404: parse_order_modify_cancel_trimmed_message;
            16w20073: parse_order_confirmation_trimmed_message;
            16w20074: parse_order_confirmation_trimmed_message;
            16w20075: parse_order_confirmation_trimmed_message;
            16w20222: parse_trade_confirmation_trimmed_message;
            16w20401: parse_quick_acknowledgement_message;
            16w20403: parse_quick_acknowledgement_message;
            16w20405: parse_quick_acknowledgement_message;
            16w20407: parse_quick_acknowledgement_message;
            16w20409: parse_quick_acknowledgement_message;
            16w20411: parse_quick_acknowledgement_message;
            16w20413: parse_quick_acknowledgement_message;
            16w20415: parse_quick_acknowledgement_message;
            16w20417: parse_quick_acknowledgement_message;
            default: accept;
        }
    }

    state parse_board_lot_in_trimmed_message {
        packet.extract(hdr.board_lot_in_trimmed_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_modify_cancel_trimmed_message {
        packet.extract(hdr.order_modify_cancel_trimmed_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_confirmation_trimmed_message {
        packet.extract(hdr.order_confirmation_trimmed_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_trade_confirmation_trimmed_message {
        packet.extract(hdr.trade_confirmation_trimmed_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_quick_acknowledgement_message {
        packet.extract(hdr.quick_acknowledgement_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_server_full_message {
        packet.extract(hdr.server_full_message);
        transition select(hdr.server_full_message.transaction_code) {
            16w2301: parse_sign_on_request_out_message;
            16w5585: parse_sign_on_request_out_message;
            16w2321: parse_sign_off_request_out_message;
            16w1601: parse_system_information_out_message;
            16w7321: parse_system_information_out_message;
            16w2401: parse_gateway_router_response_message;
            16w7307: parse_update_local_database_header_message;
            16w7308: parse_update_local_database_trailer_message;
            16w7304: parse_update_local_database_data_message;
            16w7011: parse_header_record_message;
            16w7021: parse_message_record_message;
            16w7031: parse_trailer_record_message;
            16w2073: parse_order_confirmation_message;
            16w2074: parse_order_modification_confirmation_message;
            16w2012: parse_order_response_message;
            16w2042: parse_order_response_message;
            16w2072: parse_order_response_message;
            16w2170: parse_order_response_message;
            16w2231: parse_order_response_message;
            16w9002: parse_order_response_message;
            16w2008: parse_order_response_message;
            16w2009: parse_order_response_message;
            16w2076: parse_order_response_message;
            16w2124: parse_spread_order_response_message;
            16w2125: parse_spread_order_response_message;
            16w2126: parse_spread_order_response_message;
            16w2127: parse_spread_order_response_message;
            16w2130: parse_spread_order_response_message;
            16w2131: parse_spread_order_response_message;
            16w2132: parse_spread_order_response_message;
            16w2133: parse_spread_order_response_message;
            16w2136: parse_spread_order_response_message;
            16w2154: parse_spread_order_response_message;
            16w2155: parse_spread_order_response_message;
            16w2156: parse_spread_order_response_message;
            16w9004: parse_spread_order_response_message;
            16w2222: parse_trade_confirmation_message;
            16w2212: parse_trade_confirmation_message;
            16w2282: parse_trade_confirmation_message;
            16w2286: parse_trade_confirmation_message;
            16w2287: parse_trade_confirmation_message;
            16w2288: parse_trade_confirmation_message;
            16w5731: parse_user_order_limit_update_message;
            16w5733: parse_dealer_limit_update_message;
            16w5772: parse_spread_order_limit_update_message;
            16w5295: parse_control_message_to_trader_message;
            16w1833: parse_market_statistics_report_message;
            16w11833: parse_enhanced_market_statistics_report_message;
            16w1836: parse_market_index_report_message;
            16w1837: parse_industry_index_report_message;
            16w1838: parse_sector_index_report_message;
            16w1862: parse_spread_bhavcopy_message;
            16w7732: parse_global_indices_message;
            16w7733: parse_global_contracts_message;
            16w23009: parse_secure_box_registration_response_out_message;
            16w23001: parse_box_sign_on_request_out_message;
            16w5294: parse_contingency_broadcast_message;
            16w5745: parse_collateral_user_status_change_response_message;
            16w5739: parse_user_trade_modify_cancel_status_change_response_message;
            16w5428: parse_user_address_unlock_confirm_message;
            16w5483: parse_user_address_unlock_approve_message;
            16w5484: parse_user_address_unlock_approve_message;
            16w4506: parse_giveup_confirmation_message;
            16w4507: parse_giveup_confirmation_message;
            16w2075: parse_order_cancellation_confirmation_message;
            16w1776: parse_exchange_portfolio_response_message;
            16w2302: parse_error_response_message;
            16w5717: parse_branch_order_value_limit_update_response_message;
            16w5741: parse_reset_user_password_response_message;
            16w2322: parse_invalid_message_length_response_message;
            16w5441: parse_trade_inquiry_message;
            16w2223: parse_trade_inquiry_message;
            16w23506: parse_heartbeat_message;
            16w20322: parse_box_sign_off_message;
            default: accept;
        }
    }

}

control NsefoOrderentryServerVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control NsefoOrderentryServerIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control NsefoOrderentryServerEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control NsefoOrderentryServerComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control NsefoOrderentryServerDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.packet_header);
        packet.emit(hdr.server_registration_packet);
        packet.emit(hdr.sign_on_request_out_message);
        packet.emit(hdr.sign_off_request_out_message);
        packet.emit(hdr.system_information_out_message);
        packet.emit(hdr.gateway_router_response_message);
        packet.emit(hdr.existing_encryption_tail);
        packet.emit(hdr.new_encryption_tail);
        packet.emit(hdr.update_local_database_header_message);
        packet.emit(hdr.update_local_database_trailer_message);
        packet.emit(hdr.update_local_database_data_message);
        packet.emit(hdr.security_master_change_message);
        packet.emit(hdr.security_master_change_message_st_sec_eligibility_per_mkt);
        packet.emit(hdr.participant_master_change_message);
        packet.emit(hdr.security_status_change_message);
        packet.emit(hdr.security_status_change_message_token_and_eligibility);
        packet.emit(hdr.instrument_master_change_message);
        packet.emit(hdr.download_index);
        packet.emit(hdr.download_index_download_index_details);
        packet.emit(hdr.download_index_map);
        packet.emit(hdr.download_index_map_bcast_index_map_details);
        packet.emit(hdr.message_record_message);
        packet.emit(hdr.broadcast_journal_vct_message);
        packet.emit(hdr.market_status_body);
        packet.emit(hdr.download_reference_price);
        packet.emit(hdr.download_reference_price_reference_price_record);
        packet.emit(hdr.download_logon_record);
        packet.emit(hdr.order_confirmation_message);
        packet.emit(hdr.order_modification_confirmation_message);
        packet.emit(hdr.order_response_message);
        packet.emit(hdr.spread_order_response_message);
        packet.emit(hdr.spread_order_response_message_ms_spd_leg_info);
        packet.emit(hdr.trade_confirmation_message);
        packet.emit(hdr.user_order_limit_update_message);
        packet.emit(hdr.user_order_limit_update_message_instrument_user);
        packet.emit(hdr.dealer_limit_update_message);
        packet.emit(hdr.spread_order_limit_update_message);
        packet.emit(hdr.control_message_to_trader_message);
        packet.emit(hdr.market_statistics_report_message);
        packet.emit(hdr.report_header_body);
        packet.emit(hdr.report_statistics_body);
        packet.emit(hdr.report_statistics_body_mkt_stats_data);
        packet.emit(hdr.report_trailer_body);
        packet.emit(hdr.enhanced_market_statistics_report_message);
        packet.emit(hdr.enhanced_market_statistics_report_message_enhncd_mkt_stats_data);
        packet.emit(hdr.market_index_report_message);
        packet.emit(hdr.industry_index_report_message);
        packet.emit(hdr.industry_index_report_message_industry_index);
        packet.emit(hdr.sector_index_report_message);
        packet.emit(hdr.sector_index_report_message_index_data);
        packet.emit(hdr.spread_bhavcopy_message);
        packet.emit(hdr.spread_report_header_body);
        packet.emit(hdr.spread_report_statistics_body);
        packet.emit(hdr.spread_report_statistics_body_spd_stats_data);
        packet.emit(hdr.global_indices_message);
        packet.emit(hdr.global_contracts_message);
        packet.emit(hdr.box_sign_on_request_out_message);
        packet.emit(hdr.contingency_broadcast_message);
        packet.emit(hdr.collateral_user_status_change_response_message);
        packet.emit(hdr.user_trade_modify_cancel_status_change_response_message);
        packet.emit(hdr.user_address_unlock_confirm_message);
        packet.emit(hdr.user_address_unlock_approve_message);
        packet.emit(hdr.giveup_confirmation_message);
        packet.emit(hdr.order_entry_body);
        packet.emit(hdr.spread_order_body);
        packet.emit(hdr.spread_order_body_ms_spd_leg_info);
        packet.emit(hdr.exchange_portfolio_response_message);
        packet.emit(hdr.exchange_portfolio_response_message_portfolio_data);
        packet.emit(hdr.error_response_message);
        packet.emit(hdr.branch_order_value_limit_update_response_message);
        packet.emit(hdr.branch_order_value_limit_update_response_message_branch_limits);
        packet.emit(hdr.reset_user_password_response_message);
        packet.emit(hdr.trade_inquiry_message);
        packet.emit(hdr.box_sign_off_message);
        packet.emit(hdr.server_session_packet);
        packet.emit(hdr.trimmed_message);
        packet.emit(hdr.board_lot_in_trimmed_message);
        packet.emit(hdr.order_modify_cancel_trimmed_message);
        packet.emit(hdr.order_confirmation_trimmed_message);
        packet.emit(hdr.trade_confirmation_trimmed_message);
        packet.emit(hdr.quick_acknowledgement_message);
        packet.emit(hdr.server_full_message);
    }
}

V1Switch(
    NsefoOrderentryServerParser(),
    NsefoOrderentryServerVerifyChecksum(),
    NsefoOrderentryServerIngress(),
    NsefoOrderentryServerEgress(),
    NsefoOrderentryServerComputeChecksum(),
    NsefoOrderentryServerDeparser()
) main;
