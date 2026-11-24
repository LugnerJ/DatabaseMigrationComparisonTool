CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE accounts (
  account_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  balance NUMERIC(15,2) NOT NULL DEFAULT 0,
  status VARCHAR(20) NOT NULL DEFAULT 'active',
  opened_at DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE transactions (
  transaction_id BIGSERIAL PRIMARY KEY,
  account_id INTEGER NOT NULL REFERENCES accounts(account_id),
  amount NUMERIC(15,2) NOT NULL,
  transaction_type VARCHAR(10) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE audit_log (
  log_id BIGSERIAL PRIMARY KEY,
  entity VARCHAR(50) NOT NULL,
  operation VARCHAR(10) NOT NULL,
  performed_by TEXT,
  performed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  details JSON
);
ALTER TABLE accounts ADD COLUMN last_activity TIMESTAMP WITH TIME ZONE;
REVOKE ALL ON audit_log FROM PUBLIC;
GRANT INSERT ON audit_log TO app_admin;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON accounts TO app_admin;
GRANT SELECT, INSERT ON accounts TO app_user;
GRANT ALL PRIVILEGES ON transactions TO app_admin;
GRANT SELECT, INSERT ON transactions TO app_user;
GRANT SELECT ON audit_log TO app_admin;