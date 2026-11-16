-- Reproducer for cedar_failure__42883__update__unsupported_argument_types_integer_unkno__09889f04
-- Signature: CEDAR_FAILURE|42883|UPDATE|unsupported argument types (integer, unknown) in call to to_char
-- Reduced from V20260923_084832__.sql: 49 -> 3 statements, 104 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE department_locations (
    building_name VARCHAR(100),
    floor_number INT,
    office_suite VARCHAR(50)
);

ALTER TABLE department_locations ADD COLUMN full_location_string VARCHAR(255);

UPDATE department_locations SET full_location_string = (
    building_name || ', Floor ' || TO_CHAR(floor_number, '999') || COALESCE(', ' || office_suite, '')
);
