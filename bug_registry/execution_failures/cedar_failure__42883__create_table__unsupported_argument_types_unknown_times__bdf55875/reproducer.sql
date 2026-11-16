-- Reproducer for cedar_failure__42883__create_table__unsupported_argument_types_unknown_times__bdf55875
-- Signature: CEDAR_FAILURE|42883|CREATE TABLE|unsupported argument types (unknown, timestamptz) in call to date_part
-- Reduced from V20260711_154014__.sql: 38 -> 1 statements, 48 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE public.event_logs (
    region TEXT DEFAULT (
        CASE
            WHEN date_part('hour', now()) BETWEEN 6 AND 18 THEN 'day'
            ELSE 'night'
        END
    )
);
