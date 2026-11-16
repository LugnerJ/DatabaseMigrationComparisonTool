-- Reproducer for cedar_failure__0a000__create_index__indexes_on_expressions_are_not_implement__792fcecb
-- Signature: CEDAR_FAILURE|0A000|CREATE INDEX|indexes on expressions are not implemented yet
-- Reduced from V20260918_170855__.sql: 46 -> 2 statements, 39 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE public.customers (
    email varchar(320)
);

CREATE INDEX customers_email_lower_idx
    ON public.customers (lower(email));
