-- Reproducer for cedar_failure__42883__create_table__unknown_function_or_overload_json_strip__25786dd2
-- Signature: CEDAR_FAILURE|42883|CREATE TABLE|unknown function or overload json_strip_nulls(json)
-- Reduced from V20260701_170457__.sql: 57 -> 2 statements, 49 oracle runs
-- Postgres runs every statement cleanly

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
