DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS report_viewer;
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transaction_items;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS regions;
CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INTEGER REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    loyalty_tier VARCHAR(20) DEFAULT 'BRONZE',
    metadata TEXT,
    is_deleted BOOLEAN DEFAULT FALSE,
    registered_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    account_number VARCHAR(34) NOT NULL UNIQUE,
    account_type VARCHAR(20) NOT NULL,
    balance NUMERIC(15, 2) DEFAULT 0.00,
    currency_code CHAR(3) DEFAULT 'USD',
    status VARCHAR(20) DEFAULT 'ACTIVE',
    opened_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    closed_at TIMESTAMP WITHOUT TIME ZONE
);
CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    source_account_id INTEGER REFERENCES accounts(account_id),
    destination_account_id INTEGER REFERENCES accounts(account_id),
    amount NUMERIC(15, 2) NOT NULL,
    fee_amount NUMERIC(10, 2) DEFAULT 0.00,
    exchange_rate NUMERIC(10, 6) DEFAULT 1.000000,
    status VARCHAR(30) DEFAULT 'PENDING',
    channel VARCHAR(30) DEFAULT 'ONLINE',
    ip_address VARCHAR(45),
    executed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE transaction_items (
    item_id SERIAL PRIMARY KEY,
    transaction_id INTEGER REFERENCES transactions(transaction_id),
    product_sku VARCHAR(64) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    record_id INTEGER,
    details TEXT,
    severity_level INTEGER DEFAULT 1,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO regions (region_code, region_name, tax_rate, is_active) VALUES
('NA-01', 'North America East', 0.0825, TRUE),
('NA-02', 'North America West', 0.0725, TRUE),
('EU-01', 'Europe Central', 0.1900, TRUE),
('EU-02', 'Europe West', 0.2100, TRUE),
('AP-01', 'Asia Pacific East', 0.1000, TRUE);
INSERT INTO customers (region_id, first_name, last_name, email, phone_number, credit_limit, loyalty_tier, metadata) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '+1-555-0100', 5000.00, 'SILVER', '{"source": "web", "score": 85}'),
(1, 'Jane', 'Smith', 'jane.smith@example.com', '+1-555-0101', 12000.00, 'GOLD', '{"source": "referral", "score": 92}'),
(2, 'Alice', 'Johnson', 'alice.j@example.com', '+1-555-0102', 3500.00, 'BRONZE', '{"source": "mobile", "score": 60}'),
(3, 'Hans', 'Gruber', 'hans.g@example.com', '+49-30-123456', 8000.00, 'PLATINUM', '{"source": "partner", "score": 99}'),
(4, 'Pierre', 'Dupont', 'pierre.d@example.com', '+33-1-98765432', 6000.00, 'SILVER', '{"source": "web", "score": 78}');
INSERT INTO accounts (customer_id, account_number, account_type, balance, currency_code, status) VALUES
(1, 'US123456789012345678901234567890', 'CHECKING', 25430.50, 'USD', 'ACTIVE'),
(1, 'US123456789012345678901234567891', 'SAVINGS', 150000.00, 'USD', 'ACTIVE'),
(2, 'US987654321098765432109876543210', 'CHECKING', 89200.75, 'USD', 'ACTIVE'),
(3, 'US555544443333222211110000999988', 'CHECKING', 1250.00, 'USD', 'ACTIVE'),
(4, 'DE89370400440532013000', 'CHECKING', 45000.00, 'EUR', 'ACTIVE'),
(5, 'FR7630002005500001234567890', 'SAVINGS', 32100.20, 'EUR', 'ACTIVE');
INSERT INTO transactions (source_account_id, destination_account_id, amount, fee_amount, exchange_rate, status, channel, ip_address) VALUES
(1, 2, 1500.00, 0.00, 1.000000, 'COMPLETED', 'ONLINE', '192.168.1.10'),
(3, 1, 450.50, 2.50, 1.000000, 'COMPLETED', 'MOBILE', '192.168.1.15'),
(5, 6, 1200.00, 5.00, 1.085000, 'PENDING', 'WEB', '10.0.0.5'),
(4, 2, 5000.00, 15.00, 1.120000, 'COMPLETED', 'WIRE', '172.16.0.22');
INSERT INTO transaction_items (transaction_id, product_sku, quantity, unit_price, discount_amount, total_price) VALUES
(1, 'SKU-SUBSCRIPTION-PRO', 1, 1500.00, 0.00, 1500.00),
(2, 'SKU-HARDWARE-ROUTER', 2, 224.25, 0.00, 448.50),
(3, 'SKU-LICENSE-ENTERPRISE', 1, 1200.00, 0.00, 1200.00),
(4, 'SKU-CONSULTING-HOURS', 10, 500.00, 500.00, 4500.00);
INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, details, severity_level) VALUES
('migration_admin', 'CREATE_TABLE', 'regions', NULL, 'Initial schema deployment for regions table', 1),
('migration_admin', 'CREATE_TABLE', 'customers', NULL, 'Initial schema deployment for customers table', 1),
('migration_admin', 'INSERT', 'regions', 1, 'Seeded North America East region', 2),
('migration_admin', 'INSERT', 'customers', 1, 'Seeded initial customer John Doe', 2);
GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
CREATE INDEX idx_customers_region ON customers(region_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_accounts_customer ON accounts(customer_id);
CREATE INDEX idx_transactions_source ON transactions(source_account_id);
CREATE INDEX idx_transactions_destination ON transactions(destination_account_id);
CREATE INDEX idx_transactions_status ON transactions(status);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_name);
CREATE INDEX idx_audit_logs_severity ON audit_logs(severity_level)