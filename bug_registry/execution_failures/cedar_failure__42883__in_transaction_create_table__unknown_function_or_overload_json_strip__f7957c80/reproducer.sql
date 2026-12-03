-- Reproducer for cedar_failure__42883__in_transaction_create_table__unknown_function_or_overload_json_strip__f7957c80
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: CREATE TABLE|unknown function or overload json_strip_nulls(json)
-- Reduced from V20260701_170457__.sql: 57 -> 2 statements, 49 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE SCHEMA app_platform;

CREATE TABLE app_platform.users_account (
    profile JSON DEFAULT json_strip_nulls(
        json_build_object(
            'title', '',
            'department', '',
            'phones', json_build_array(),
            'tags', json_build_array('new'),
            'preferences', json_build_object('theme', 'system', 'digest', 'weekly')
        )
    )
);
