-- Reproducer for cedar_failure__08006__create_role__an_i_o_error_occurred_while_sending_to_t__53be5519
-- Signature: CEDAR_FAILURE|08006|CREATE ROLE|An I/O error occurred while sending to the backend.
-- Reduced from V20260625_120152__.sql: 22 -> 1 statements, 5 oracle runs
-- Postgres runs every statement cleanly

CREATE ROLE app_admin;
