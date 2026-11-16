-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_double_precis__437c0ebc
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (double precision, unknown) in call to to_char
-- Reduced from V20260923_090325__.sql: 37 -> 2 statements, 194 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers (
    customer_id UUID,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER,
    risk_score NUMERIC(5, 2),
    account_balance NUMERIC(12, 2),
    notes TEXT
);

INSERT INTO customers (
    customer_id, 
    first_name, 
    last_name, 
    email, 
    phone_number, 
    date_of_birth, 
    loyalty_points, 
    risk_score, 
    account_balance, 
    notes
) VALUES (
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d',
    'Alexander',
    'Hamilton',
    'alexander.hamilton.test' || CAST(FLOOR(RANDOM() * 100000) AS VARCHAR) || '@domain.org',
    '+1-555-' || CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR) || '-' || CAST(FLOOR(1000 + RANDOM() * 9000) AS VARCHAR),
    '1755-01-11'::DATE,
    ROUND(EXP(4.5) * 1.5)::INTEGER,
    LEAST(GREATEST(ROUND((RANDOM() * 50.0 + 10.0)::NUMERIC, 2), 0.0), 100.0),
    ROUND((RANDOM() * 10000.0 - 2000.0)::NUMERIC, 2),
    'Founding father of the financial system. Risk score generated using mathematical growth of exponent logs: ' || TO_CHAR(LN(100.0), 'FM999.9999')
);
