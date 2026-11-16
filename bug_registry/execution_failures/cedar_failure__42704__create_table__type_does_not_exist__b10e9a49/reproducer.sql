-- Reproducer for cedar_failure__42704__create_table__type_does_not_exist__b10e9a49
-- Signature: CEDAR_FAILURE|42704|CREATE TABLE|type "?" does not exist
-- Reduced from V20260720_162650__.sql: 35 -> 1 statements, 20 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE product_catalog (
    release_date TIME WITH TIME ZONE
);
