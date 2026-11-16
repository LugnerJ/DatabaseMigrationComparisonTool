-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_date_unknown__9dcfac78
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (date, unknown) in call to to_char
-- Reduced from V20260929_112937__.sql: 50 -> 2 statements, 49 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE departments (
    department_name VARCHAR(150),
    cost_center_code VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(150)
);

INSERT INTO departments (department_name, cost_center_code, budget, manager_name)
VALUES
(
    UPPER('Human Resources'),
    'HR-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || LPAD(CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR), 3, '0'),
    CAST(150000.00 + (RANDOM() * 50000.00) AS NUMERIC(15, 2)),
    'Sarah Jenkins'
),
(
    UPPER('Engineering'),
    'ENG-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || LPAD(CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR), 3, '0'),
    CAST(800000.00 + (RANDOM() * 200000.00) AS NUMERIC(15, 2)),
    'David Lightman'
),
(
    UPPER('Sales and Marketing'),
    'MKT-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || LPAD(CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR), 3, '0'),
    CAST(450000.00 + (RANDOM() * 100000.00) AS NUMERIC(15, 2)),
    'Elena Rostova'
);
