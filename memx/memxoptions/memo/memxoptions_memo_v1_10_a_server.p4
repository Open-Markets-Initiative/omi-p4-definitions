// P4_16 (v1model) definition for: Memx MemxOptions Memo Sbe v1.10.a
// 
// Protocol:
//   Organization: The Members Exchange
//   Protocol: Members Orders
//   Encoding: Simple Binary Encoding
//   Version: 1.10.a
//   Date: 2/25/2026
//   Specification: MXOP-Specifications-20260225.zip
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

header common_header_t {
    bit<8> message_type;
    bit<16> message_length;
}

header login_accepted_message_t {
    bit<8> supported_request_mode;
}

header login_rejected_message_t {
    bit<8> login_reject_code;
}

header start_of_session_message_t {
    bit<64> session_id;
}

header replay_begin_message_t {
    bit<64> next_sequence_number;
    bit<32> pending_message_count;
}

header replay_rejected_message_t {
    bit<8> replay_reject_code;
}

header replay_complete_message_t {
    bit<32> message_count;
}

header stream_begin_message_t {
    bit<64> next_sequence_number;
    bit<64> max_sequence_number;
}

header stream_rejected_message_t {
    bit<8> stream_reject_code;
}

header stream_complete_message_t {
    bit<64> total_sequence_count;
}

header sequenced_message_t {
    bit<16> block_length;
    bit<8> template_id;
    bit<8> schema_id;
    bit<16> version;
    bit<8> num_groups;
}

header execution_report_new_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> order_qty;
    bit<8> ord_type;
    bit<64> price_optional;
    bit<8> time_in_force;
    bit<8> position_effect_optional;
    bit<13> reserved_4_to_16;
    bit<1> external_routing_not_allowed;
    bit<1> intermarket_sweep;
    bit<1> participate_do_not_initiate;
    bit<8> trading_capacity;
    bit<8> reprice_frequency;
    bit<8> reprice_behavior;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
    bit<64> transact_time;
    bit<16> mtp_group_id;
    bit<8> match_trade_prevention;
    bit<16> cancel_group_id;
    bit<16> risk_group_id;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header execution_report_new_message_parties_group_t {
    bit<128> party_id;
    bit<8> party_id_source;
    bit<8> party_role;
}

header execution_report_bulk_quote_pending_new_message_t {
    bit<160> clordid;
    bit<48> symbol;
    bit<8> time_in_force;
    bit<13> reserved_4_to_16;
    bit<1> external_routing_not_allowed;
    bit<1> intermarket_sweep;
    bit<1> participate_do_not_initiate;
    bit<8> trading_capacity;
    bit<64> sending_time;
    bit<64> transact_time;
    bit<16> mtp_group_id;
    bit<8> match_trade_prevention;
    bit<16> cancel_group_id;
    bit<16> risk_group_id;
    bit<8> number_of_orders;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header execution_report_bulk_quote_pending_new_message_parties_group_t {
    bit<128> party_id;
    bit<8> party_id_source;
    bit<8> party_role;
}

header execution_report_bulk_quote_component_new_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> order_qty;
    bit<64> price_optional;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
    bit<64> transact_time;
}

header execution_report_rejected_message_t {
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<16> order_reject_reason;
    bit<64> security_id;
    bit<8> side;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
}

header execution_report_trade_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> trd_match_id;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> last_qty;
    bit<64> last_px;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
    bit<64> transact_time;
    bit<8> last_liquidity_ind;
    bit<32> last_mkt;
    bit<8> position_effect;
    bit<8> trading_capacity;
    bit<8> contra_trading_capacity;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header execution_report_trade_message_parties_group_t {
    bit<128> party_id;
    bit<8> party_id_source;
    bit<8> party_role;
}

header execution_report_pending_cancel_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<160> origclordid;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side_optional;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
}

header execution_report_canceled_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<160> origclordid_optional;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<8> cancel_reason;
    bit<64> security_id;
    bit<8> side_optional;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
    bit<64> transact_time;
    bit<8> orig_list_seq_no;
}

header execution_report_pending_replace_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<160> origclordid;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> order_qty;
    bit<8> ord_type;
    bit<64> price_optional;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
}

header execution_report_replaced_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<160> origclordid;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> order_qty;
    bit<8> ord_type;
    bit<64> price_optional;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
    bit<64> transact_time;
    bit<8> orig_list_seq_no;
}

header execution_report_trade_correction_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> trd_match_id;
    bit<64> exec_id;
    bit<64> exec_ref_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> last_qty;
    bit<64> last_px;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
}

header execution_report_trade_break_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> trd_match_id;
    bit<64> exec_id;
    bit<64> exec_ref_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> side;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
}

header execution_report_restatement_message_t {
    bit<64> order_id;
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<64> exec_id;
    bit<8> ord_status;
    bit<64> security_id;
    bit<8> exec_restatement_reason;
    bit<8> extended_restatement_reason;
    bit<8> side;
    bit<64> last_px;
    bit<32> last_qty_optional;
    bit<32> leaves_qty;
    bit<32> cum_qty;
    bit<64> sending_time;
    bit<64> transact_time;
}

header pending_mass_cancel_message_t {
    bit<160> clordid;
    bit<5> reserved_4_to_8;
    bit<1> cancel_orders_from_this_port_only;
    bit<1> send_cancels;
    bit<1> lockout;
    bit<64> lockout_id_optional;
    bit<32> efid_optional;
    bit<8> underlying_or_series;
    bit<48> underlier;
    bit<64> options_security_id_optional;
    bit<16> cancel_group_id;
    bit<64> sending_time;
}

header mass_cancel_reject_message_t {
    bit<160> clordid;
    bit<16> mass_cancel_reject_reason;
    bit<32> efid_optional;
    bit<8> underlying_or_series_optional;
    bit<48> underlier_optional;
    bit<64> options_security_id_optional;
    bit<16> cancel_group_id;
    bit<5> reserved_4_to_8;
    bit<1> cancel_orders_from_this_port_only;
    bit<1> send_cancels;
    bit<1> lockout;
    bit<64> sending_time;
}

header mass_cancel_done_message_t {
    bit<160> clordid;
    bit<32> total_affected_orders;
    bit<64> sending_time;
    bit<64> transact_time;
}

header order_cancel_reject_message_t {
    bit<160> clordid;
    bit<8> list_seq_no;
    bit<8> cxl_rej_response_to;
    bit<16> cxl_rej_reason;
    bit<64> options_security_id_optional;
    bit<8> side_optional;
    bit<64> sending_time;
}

header allocation_instruction_ack_message_t {
    bit<64> sending_time;
    bit<160> alloc_id;
    bit<8> alloc_type;
    bit<8> alloc_trans_type;
    bit<160> secondary_alloc_id;
    bit<160> ref_alloc_id_optional;
    bit<8> alloc_status;
    bit<16> alloc_rej_code;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header allocation_instruction_ack_message_reported_allocations_group_t {
    bit<32> alloc_qty;
    bit<8> alloc_position_effect;
    bit<8> trading_capacity_optional;
    bit<160> alloc_id;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header allocation_instruction_alert_message_t {
    bit<64> sending_time;
    bit<160> alloc_id;
    bit<8> alloc_type;
    bit<8> alloc_trans_type;
    bit<160> ref_alloc_id_optional;
    bit<16> alloc_canc_replace_reason;
    bit<8> side;
    bit<64> security_id;
    bit<64> trade_date;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header allocation_instruction_alert_message_execution_allocations_group_t {
    bit<64> trade_id;
    bit<32> last_qty;
    bit<64> last_px;
}

header allocation_instruction_alert_message_reported_allocations_group_header_t {
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header allocation_instruction_alert_message_reported_allocations_group_t {
    bit<32> alloc_qty;
    bit<8> alloc_position_effect;
    bit<8> trading_capacity_optional;
    bit<160> alloc_id;
    bit<8> block_length_short;
    bit<8> num_in_group;
}

header user_notification_message_t {
    bit<64> sending_time;
    bit<8> user_status;
}

header mass_cancel_clear_lockout_reject_message_t {
    bit<160> clordid;
    bit<48> underlier;
    bit<64> lockout_id;
    bit<16> rej_reason;
    bit<64> sending_time;
}

header mass_cancel_clear_lockout_done_message_t {
    bit<160> clordid;
    bit<48> underlier;
    bit<64> lockout_id;
    bit<64> sending_time;
    bit<64> transact_time;
}

header mass_cancel_bulk_clear_lockout_reject_message_t {
    bit<160> clordid;
    bit<16> rej_reason;
    bit<64> sending_time;
}

header mass_cancel_bulk_clear_lockout_accepted_message_t {
    bit<160> clordid;
    bit<64> sending_time;
}

struct metadata_t {
    bit<1> dispatched;
    bit<8> execution_report_new_message_parties_group_remaining;
    bit<8> execution_report_bulk_quote_pending_new_message_parties_group_remaining;
    bit<8> execution_report_trade_message_parties_group_remaining;
    bit<8> allocation_instruction_ack_message_reported_allocations_group_remaining;
    bit<8> allocation_instruction_alert_message_execution_allocations_group_remaining;
    bit<8> allocation_instruction_alert_message_reported_allocations_group_remaining;
}

struct headers_t {
    common_header_t common_header;
    login_accepted_message_t login_accepted_message;
    login_rejected_message_t login_rejected_message;
    start_of_session_message_t start_of_session_message;
    replay_begin_message_t replay_begin_message;
    replay_rejected_message_t replay_rejected_message;
    replay_complete_message_t replay_complete_message;
    stream_begin_message_t stream_begin_message;
    stream_rejected_message_t stream_rejected_message;
    stream_complete_message_t stream_complete_message;
    sequenced_message_t sequenced_message;
    execution_report_new_message_t execution_report_new_message;
    execution_report_new_message_parties_group_t execution_report_new_message_parties_group[MAX_MESSAGES];
    execution_report_bulk_quote_pending_new_message_t execution_report_bulk_quote_pending_new_message;
    execution_report_bulk_quote_pending_new_message_parties_group_t execution_report_bulk_quote_pending_new_message_parties_group[MAX_MESSAGES];
    execution_report_bulk_quote_component_new_message_t execution_report_bulk_quote_component_new_message;
    execution_report_rejected_message_t execution_report_rejected_message;
    execution_report_trade_message_t execution_report_trade_message;
    execution_report_trade_message_parties_group_t execution_report_trade_message_parties_group[MAX_MESSAGES];
    execution_report_pending_cancel_message_t execution_report_pending_cancel_message;
    execution_report_canceled_message_t execution_report_canceled_message;
    execution_report_pending_replace_message_t execution_report_pending_replace_message;
    execution_report_replaced_message_t execution_report_replaced_message;
    execution_report_trade_correction_message_t execution_report_trade_correction_message;
    execution_report_trade_break_message_t execution_report_trade_break_message;
    execution_report_restatement_message_t execution_report_restatement_message;
    pending_mass_cancel_message_t pending_mass_cancel_message;
    mass_cancel_reject_message_t mass_cancel_reject_message;
    mass_cancel_done_message_t mass_cancel_done_message;
    order_cancel_reject_message_t order_cancel_reject_message;
    allocation_instruction_ack_message_t allocation_instruction_ack_message;
    allocation_instruction_ack_message_reported_allocations_group_t allocation_instruction_ack_message_reported_allocations_group[MAX_MESSAGES];
    allocation_instruction_alert_message_t allocation_instruction_alert_message;
    allocation_instruction_alert_message_execution_allocations_group_t allocation_instruction_alert_message_execution_allocations_group[MAX_MESSAGES];
    allocation_instruction_alert_message_reported_allocations_group_header_t allocation_instruction_alert_message_reported_allocations_group_header;
    allocation_instruction_alert_message_reported_allocations_group_t allocation_instruction_alert_message_reported_allocations_group[MAX_MESSAGES];
    user_notification_message_t user_notification_message;
    mass_cancel_clear_lockout_reject_message_t mass_cancel_clear_lockout_reject_message;
    mass_cancel_clear_lockout_done_message_t mass_cancel_clear_lockout_done_message;
    mass_cancel_bulk_clear_lockout_reject_message_t mass_cancel_bulk_clear_lockout_reject_message;
    mass_cancel_bulk_clear_lockout_accepted_message_t mass_cancel_bulk_clear_lockout_accepted_message;
}

parser MemxoptionsMemoServerParser(packet_in packet, out headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    state start {
        packet.extract(hdr.common_header);
        transition select(hdr.common_header.message_type) {
            8w0: parse_heartbeat_message;
            8w1: parse_login_accepted_message;
            8w2: parse_login_rejected_message;
            8w3: parse_start_of_session_message;
            8w4: parse_end_of_session_message;
            8w5: parse_replay_begin_message;
            8w6: parse_replay_rejected_message;
            8w7: parse_replay_complete_message;
            8w8: parse_stream_begin_message;
            8w9: parse_stream_rejected_message;
            8w10: parse_stream_complete_message;
            8w11: parse_sequenced_message;
            default: accept;
        }
    }

    state parse_heartbeat_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_accepted_message {
        packet.extract(hdr.login_accepted_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_login_rejected_message {
        packet.extract(hdr.login_rejected_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_start_of_session_message {
        packet.extract(hdr.start_of_session_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_end_of_session_message {
        meta.dispatched = 1;
        transition accept;
    }

    state parse_replay_begin_message {
        packet.extract(hdr.replay_begin_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_replay_rejected_message {
        packet.extract(hdr.replay_rejected_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_replay_complete_message {
        packet.extract(hdr.replay_complete_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_stream_begin_message {
        packet.extract(hdr.stream_begin_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_stream_rejected_message {
        packet.extract(hdr.stream_rejected_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_stream_complete_message {
        packet.extract(hdr.stream_complete_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_sequenced_message {
        packet.extract(hdr.sequenced_message);
        meta.dispatched = 1;
        transition select(hdr.sequenced_message.template_id) {
            8w11: parse_execution_report_new_message;
            8w12: parse_execution_report_bulk_quote_pending_new_message;
            8w13: parse_execution_report_bulk_quote_component_new_message;
            8w14: parse_execution_report_rejected_message;
            8w15: parse_execution_report_trade_message;
            8w16: parse_execution_report_pending_cancel_message;
            8w17: parse_execution_report_canceled_message;
            8w18: parse_execution_report_pending_replace_message;
            8w19: parse_execution_report_replaced_message;
            8w20: parse_execution_report_trade_correction_message;
            8w21: parse_execution_report_trade_break_message;
            8w22: parse_execution_report_restatement_message;
            8w23: parse_pending_mass_cancel_message;
            8w24: parse_mass_cancel_reject_message;
            8w25: parse_mass_cancel_done_message;
            8w26: parse_order_cancel_reject_message;
            8w27: parse_allocation_instruction_ack_message;
            8w28: parse_allocation_instruction_alert_message;
            8w29: parse_user_notification_message;
            8w30: parse_mass_cancel_clear_lockout_reject_message;
            8w31: parse_mass_cancel_clear_lockout_done_message;
            8w35: parse_mass_cancel_bulk_clear_lockout_reject_message;
            8w36: parse_mass_cancel_bulk_clear_lockout_accepted_message;
            default: accept;
        }
    }

    state parse_execution_report_new_message {
        packet.extract(hdr.execution_report_new_message);
        meta.dispatched = 1;
        meta.execution_report_new_message_parties_group_remaining = hdr.execution_report_new_message.num_in_group;
        transition select(meta.execution_report_new_message_parties_group_remaining) {
            8w0: accept;
            default: parse_execution_report_new_message_parties_group;
        }
    }

    state parse_execution_report_new_message_parties_group {
        packet.extract(hdr.execution_report_new_message_parties_group.next);
        meta.execution_report_new_message_parties_group_remaining = meta.execution_report_new_message_parties_group_remaining - 1;
        transition select(meta.execution_report_new_message_parties_group_remaining) {
            8w0: accept;
            default: parse_execution_report_new_message_parties_group;
        }
    }

    state parse_execution_report_bulk_quote_pending_new_message {
        packet.extract(hdr.execution_report_bulk_quote_pending_new_message);
        meta.dispatched = 1;
        meta.execution_report_bulk_quote_pending_new_message_parties_group_remaining = hdr.execution_report_bulk_quote_pending_new_message.num_in_group;
        transition select(meta.execution_report_bulk_quote_pending_new_message_parties_group_remaining) {
            8w0: accept;
            default: parse_execution_report_bulk_quote_pending_new_message_parties_group;
        }
    }

    state parse_execution_report_bulk_quote_pending_new_message_parties_group {
        packet.extract(hdr.execution_report_bulk_quote_pending_new_message_parties_group.next);
        meta.execution_report_bulk_quote_pending_new_message_parties_group_remaining = meta.execution_report_bulk_quote_pending_new_message_parties_group_remaining - 1;
        transition select(meta.execution_report_bulk_quote_pending_new_message_parties_group_remaining) {
            8w0: accept;
            default: parse_execution_report_bulk_quote_pending_new_message_parties_group;
        }
    }

    state parse_execution_report_bulk_quote_component_new_message {
        packet.extract(hdr.execution_report_bulk_quote_component_new_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_rejected_message {
        packet.extract(hdr.execution_report_rejected_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_trade_message {
        packet.extract(hdr.execution_report_trade_message);
        meta.dispatched = 1;
        meta.execution_report_trade_message_parties_group_remaining = hdr.execution_report_trade_message.num_in_group;
        transition select(meta.execution_report_trade_message_parties_group_remaining) {
            8w0: accept;
            default: parse_execution_report_trade_message_parties_group;
        }
    }

    state parse_execution_report_trade_message_parties_group {
        packet.extract(hdr.execution_report_trade_message_parties_group.next);
        meta.execution_report_trade_message_parties_group_remaining = meta.execution_report_trade_message_parties_group_remaining - 1;
        transition select(meta.execution_report_trade_message_parties_group_remaining) {
            8w0: accept;
            default: parse_execution_report_trade_message_parties_group;
        }
    }

    state parse_execution_report_pending_cancel_message {
        packet.extract(hdr.execution_report_pending_cancel_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_canceled_message {
        packet.extract(hdr.execution_report_canceled_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_pending_replace_message {
        packet.extract(hdr.execution_report_pending_replace_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_replaced_message {
        packet.extract(hdr.execution_report_replaced_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_trade_correction_message {
        packet.extract(hdr.execution_report_trade_correction_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_trade_break_message {
        packet.extract(hdr.execution_report_trade_break_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_execution_report_restatement_message {
        packet.extract(hdr.execution_report_restatement_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_pending_mass_cancel_message {
        packet.extract(hdr.pending_mass_cancel_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_mass_cancel_reject_message {
        packet.extract(hdr.mass_cancel_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_mass_cancel_done_message {
        packet.extract(hdr.mass_cancel_done_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_order_cancel_reject_message {
        packet.extract(hdr.order_cancel_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_allocation_instruction_ack_message {
        packet.extract(hdr.allocation_instruction_ack_message);
        meta.dispatched = 1;
        meta.allocation_instruction_ack_message_reported_allocations_group_remaining = hdr.allocation_instruction_ack_message.num_in_group;
        transition select(meta.allocation_instruction_ack_message_reported_allocations_group_remaining) {
            8w0: accept;
            default: parse_allocation_instruction_ack_message_reported_allocations_group;
        }
    }

    state parse_allocation_instruction_ack_message_reported_allocations_group {
        packet.extract(hdr.allocation_instruction_ack_message_reported_allocations_group.next);
        meta.allocation_instruction_ack_message_reported_allocations_group_remaining = meta.allocation_instruction_ack_message_reported_allocations_group_remaining - 1;
        transition select(meta.allocation_instruction_ack_message_reported_allocations_group_remaining) {
            8w0: accept;
            default: parse_allocation_instruction_ack_message_reported_allocations_group;
        }
    }

    state parse_allocation_instruction_alert_message {
        packet.extract(hdr.allocation_instruction_alert_message);
        meta.dispatched = 1;
        meta.allocation_instruction_alert_message_execution_allocations_group_remaining = hdr.allocation_instruction_alert_message.num_in_group;
        transition select(meta.allocation_instruction_alert_message_execution_allocations_group_remaining) {
            8w0: read_allocation_instruction_alert_message_reported_allocations_group;
            default: parse_allocation_instruction_alert_message_execution_allocations_group;
        }
    }

    state parse_allocation_instruction_alert_message_execution_allocations_group {
        packet.extract(hdr.allocation_instruction_alert_message_execution_allocations_group.next);
        meta.allocation_instruction_alert_message_execution_allocations_group_remaining = meta.allocation_instruction_alert_message_execution_allocations_group_remaining - 1;
        transition select(meta.allocation_instruction_alert_message_execution_allocations_group_remaining) {
            8w0: read_allocation_instruction_alert_message_reported_allocations_group;
            default: parse_allocation_instruction_alert_message_execution_allocations_group;
        }
    }

    state read_allocation_instruction_alert_message_reported_allocations_group {
        packet.extract(hdr.allocation_instruction_alert_message_reported_allocations_group_header);
        meta.allocation_instruction_alert_message_reported_allocations_group_remaining = hdr.allocation_instruction_alert_message_reported_allocations_group_header.num_in_group;
        transition select(meta.allocation_instruction_alert_message_reported_allocations_group_remaining) {
            8w0: accept;
            default: parse_allocation_instruction_alert_message_reported_allocations_group;
        }
    }

    state parse_allocation_instruction_alert_message_reported_allocations_group {
        packet.extract(hdr.allocation_instruction_alert_message_reported_allocations_group.next);
        meta.allocation_instruction_alert_message_reported_allocations_group_remaining = meta.allocation_instruction_alert_message_reported_allocations_group_remaining - 1;
        transition select(meta.allocation_instruction_alert_message_reported_allocations_group_remaining) {
            8w0: accept;
            default: parse_allocation_instruction_alert_message_reported_allocations_group;
        }
    }

    state parse_user_notification_message {
        packet.extract(hdr.user_notification_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_mass_cancel_clear_lockout_reject_message {
        packet.extract(hdr.mass_cancel_clear_lockout_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_mass_cancel_clear_lockout_done_message {
        packet.extract(hdr.mass_cancel_clear_lockout_done_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_mass_cancel_bulk_clear_lockout_reject_message {
        packet.extract(hdr.mass_cancel_bulk_clear_lockout_reject_message);
        meta.dispatched = 1;
        transition accept;
    }

    state parse_mass_cancel_bulk_clear_lockout_accepted_message {
        packet.extract(hdr.mass_cancel_bulk_clear_lockout_accepted_message);
        meta.dispatched = 1;
        transition accept;
    }

}

control MemxoptionsMemoServerVerifyChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MemxoptionsMemoServerIngress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
        if (meta.dispatched == 1) {
            standard_metadata.egress_spec = FORWARD_PORT;
        }
        else {
            mark_to_drop(standard_metadata);
        }
    }
}

control MemxoptionsMemoServerEgress(inout headers_t hdr, inout metadata_t meta, inout standard_metadata_t standard_metadata) {
    apply {
    }
}

control MemxoptionsMemoServerComputeChecksum(inout headers_t hdr, inout metadata_t meta) {
    apply {
    }
}

control MemxoptionsMemoServerDeparser(packet_out packet, in headers_t hdr) {
    apply {
        packet.emit(hdr.common_header);
        packet.emit(hdr.login_accepted_message);
        packet.emit(hdr.login_rejected_message);
        packet.emit(hdr.start_of_session_message);
        packet.emit(hdr.replay_begin_message);
        packet.emit(hdr.replay_rejected_message);
        packet.emit(hdr.replay_complete_message);
        packet.emit(hdr.stream_begin_message);
        packet.emit(hdr.stream_rejected_message);
        packet.emit(hdr.stream_complete_message);
        packet.emit(hdr.sequenced_message);
        packet.emit(hdr.execution_report_new_message);
        packet.emit(hdr.execution_report_new_message_parties_group);
        packet.emit(hdr.execution_report_bulk_quote_pending_new_message);
        packet.emit(hdr.execution_report_bulk_quote_pending_new_message_parties_group);
        packet.emit(hdr.execution_report_bulk_quote_component_new_message);
        packet.emit(hdr.execution_report_rejected_message);
        packet.emit(hdr.execution_report_trade_message);
        packet.emit(hdr.execution_report_trade_message_parties_group);
        packet.emit(hdr.execution_report_pending_cancel_message);
        packet.emit(hdr.execution_report_canceled_message);
        packet.emit(hdr.execution_report_pending_replace_message);
        packet.emit(hdr.execution_report_replaced_message);
        packet.emit(hdr.execution_report_trade_correction_message);
        packet.emit(hdr.execution_report_trade_break_message);
        packet.emit(hdr.execution_report_restatement_message);
        packet.emit(hdr.pending_mass_cancel_message);
        packet.emit(hdr.mass_cancel_reject_message);
        packet.emit(hdr.mass_cancel_done_message);
        packet.emit(hdr.order_cancel_reject_message);
        packet.emit(hdr.allocation_instruction_ack_message);
        packet.emit(hdr.allocation_instruction_ack_message_reported_allocations_group);
        packet.emit(hdr.allocation_instruction_alert_message);
        packet.emit(hdr.allocation_instruction_alert_message_execution_allocations_group);
        packet.emit(hdr.allocation_instruction_alert_message_reported_allocations_group_header);
        packet.emit(hdr.allocation_instruction_alert_message_reported_allocations_group);
        packet.emit(hdr.user_notification_message);
        packet.emit(hdr.mass_cancel_clear_lockout_reject_message);
        packet.emit(hdr.mass_cancel_clear_lockout_done_message);
        packet.emit(hdr.mass_cancel_bulk_clear_lockout_reject_message);
        packet.emit(hdr.mass_cancel_bulk_clear_lockout_accepted_message);
    }
}

V1Switch(
    MemxoptionsMemoServerParser(),
    MemxoptionsMemoServerVerifyChecksum(),
    MemxoptionsMemoServerIngress(),
    MemxoptionsMemoServerEgress(),
    MemxoptionsMemoServerComputeChecksum(),
    MemxoptionsMemoServerDeparser()
) main;
