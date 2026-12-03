-- Reproducer for cedar_failure__0lp01__in_transaction_grant_on_table__invalid_privilege_type_insert_delete_tru__37990bd0
-- Signature: CEDAR_FAILURE|0LP01|IN TRANSACTION: GRANT ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
-- Reduced from V20260918_170108__.sql: 79 -> 12 statements, 72 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE USER app_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE categories_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE inventory_movements_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE payments_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE shipment_tracking_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

GRANT ALL PRIVILEGES ON customers_id_seq, addresses_id_seq, categories_id_seq, products_id_seq, inventory_movements_id_seq, orders_id_seq, order_items_id_seq, payments_id_seq, shipment_tracking_id_seq, audit_events_id_seq TO app_owner;
