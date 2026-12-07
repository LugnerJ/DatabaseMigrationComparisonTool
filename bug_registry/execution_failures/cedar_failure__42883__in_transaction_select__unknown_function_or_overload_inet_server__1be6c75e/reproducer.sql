-- Reproducer for cedar_failure__42883__in_transaction_select__unknown_function_or_overload_inet_server__1be6c75e
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: SELECT|unknown function or overload inet_server_addr()
-- Reduced from V20261126_140220__.sql: 150 -> 1 statements, 17 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

SELECT inet_server_addr();
