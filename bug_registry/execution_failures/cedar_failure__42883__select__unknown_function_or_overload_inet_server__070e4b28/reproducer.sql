-- Reproducer for cedar_failure__42883__select__unknown_function_or_overload_inet_server__070e4b28
-- Signature: CEDAR_FAILURE|42883|SELECT|unknown function or overload inet_server_addr()
-- Reduced from V20261126_140220__.sql: 150 -> 1 statements, 17 oracle runs
-- Postgres runs every statement cleanly

SELECT inet_server_addr();
