-- Reproducer for cedar_failure__42601__in_transaction_create_function__sql_regular_functions_must_contain_a_sin__c572e4cd
-- Signature: CEDAR_FAILURE|42601|IN TRANSACTION: CREATE FUNCTION|SQL regular functions must contain a single scalar select expression
-- Reduced from V20260820_152052__.sql: 100 -> 2 statements, 240 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE order_items (
    order_id bigint,
    quantity integer,
    unit_price numeric(14,2),
    discount_amount numeric(14,2),
    tax_amount numeric(14,2)
);

CREATE OR REPLACE FUNCTION calculate_order_total(input_order_id bigint)
RETURNS numeric
LANGUAGE SQL
STABLE
RETURNS NULL ON NULL INPUT
AS $function$
    SELECT COALESCE(
        SUM(
            (
                (oi.quantity::numeric * oi.unit_price)
                - oi.discount_amount
                + oi.tax_amount
            )
        ),
        0.00
    )::numeric(16,2)
    FROM order_items AS oi
    WHERE oi.order_id = input_order_id
$function$;
