DROP TABLE IF EXISTS transaction_audit CASCADE;
DROP TABLE IF EXISTS transactions CASCADE;
DROP TABLE IF EXISTS accounts CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP ROLE IF EXISTS data_engineer;
DROP ROLE IF EXISTS data_analyst;
DROP ROLE IF EXISTS compliance_officer;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    account_type TEXT NOT NULL,
    balance NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    opened_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES accounts(account_id),
    amount NUMERIC(18,2) NOT NULL,
    transaction_type TEXT NOT NULL,
    initiated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    status TEXT NOT NULL DEFAULT 'pending'
);
CREATE TABLE transaction_audit (
    audit_id BIGSERIAL PRIMARY KEY,
    transaction_id BIGINT NOT NULL REFERENCES transactions(transaction_id),
    audit_event TEXT NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT now(),
    changed_by TEXT NOT NULL
);
CREATE ROLE data_engineer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE compliance_officer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT INSERT, UPDATE, DELETE ON transactions TO data_engineer;
GRANT SELECT ON transactions, accounts, customers TO data_analyst;
GRANT SELECT, INSERT ON transaction_audit TO compliance_officer;
GRANT SELECT, UPDATE ON accounts TO data_engineer;
GRANT SELECT ON customers TO compliance_officer;