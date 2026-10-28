BEGIN;
CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_user NOLOGIN;
CREATE ROLE reporter NOLOGIN;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER basic_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_admin TO admin_user;
GRANT app_user TO basic_user;
GRANT reporter TO report_user;
CREATE SCHEMA app;
CREATE SCHEMA reporting;
CREATE TABLE app.customers (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE app.customers OWNER TO app_admin;
CREATE TABLE app.accounts (
  id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL,
  balance NUMERIC(15,2) DEFAULT 0.00,
  status VARCHAR(20) NOT NULL,
  opened_at DATE DEFAULT CURRENT_DATE,
  FOREIGN KEY (customer_id) REFERENCES app.customers(id) 
);
ALTER TABLE app.accounts OWNER TO app_admin;
CREATE TABLE app.transactions (
  id BIGSERIAL PRIMARY KEY,
  account_id INT NOT NULL,
  amount NUMERIC(15,2) NOT NULL,
  transaction_type VARCHAR(50) NOT NULL CHECK (transaction_type IN ('deposit','withdrawal','transfer')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (account_id) REFERENCES app.accounts(id) 
);
ALTER TABLE app.transactions OWNER TO app_admin;
CREATE TABLE reporting.monthly_summary (
  report_id SERIAL PRIMARY KEY,
  account_id INT NOT NULL,
  year INT NOT NULL,
  month INT NOT NULL CHECK (month BETWEEN 1 AND 12),
  total_deposits NUMERIC(15,2) NOT NULL,
  total_withdrawals NUMERIC(15,2) NOT NULL,
  generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (account_id) REFERENCES app.accounts(id)
);
ALTER TABLE reporting.monthly_summary OWNER TO app_admin;
GRANT USAGE ON SCHEMA app TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT USAGE ON SCHEMA reporting TO reporter;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO reporter;
REVOKE ALL PRIVILEGES ON SCHEMA app FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA reporting FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA app FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting FROM PUBLIC;
COMMIT;