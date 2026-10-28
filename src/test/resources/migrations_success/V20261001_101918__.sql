DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS transaction_lines;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS ledger_accounts;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS cost_centers;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS ledger_analyst;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS audit_officer;

CREATE USER ledger_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_officer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    failed_login_attempts INT DEFAULT 0 NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE cost_centers (
    cost_center_id UUID PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    manager_user_id UUID REFERENCES app_users(user_id),
    budget_allocated NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    budget_spent NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE inventory_items (
    item_id UUID PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    cost_center_id UUID REFERENCES cost_centers(cost_center_id),
    unit_price NUMERIC(12, 4) NOT NULL,
    quantity_on_hand INT DEFAULT 0 NOT NULL,
    reorder_level INT DEFAULT 10 NOT NULL,
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    meta_data JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE ledger_accounts (
    account_id UUID PRIMARY KEY,
    account_number VARCHAR(50) NOT NULL UNIQUE,
    account_name VARCHAR(150) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    parent_account_id UUID REFERENCES ledger_accounts(account_id),
    current_balance NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    is_reconciled BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE transactions (
    transaction_id UUID PRIMARY KEY,
    transaction_number VARCHAR(100) NOT NULL UNIQUE,
    transaction_date DATE NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE,
    description VARCHAR(500),
    status VARCHAR(50) DEFAULT 'DRAFT' NOT NULL,
    created_by_user_id UUID REFERENCES app_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE transaction_lines (
    line_id UUID PRIMARY KEY,
    transaction_id UUID NOT NULL REFERENCES transactions(transaction_id) ON DELETE CASCADE,
    account_id UUID NOT NULL REFERENCES ledger_accounts(account_id),
    cost_center_id UUID REFERENCES cost_centers(cost_center_id),
    debit_amount NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    credit_amount NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    line_description VARCHAR(500),
    reconciliation_date DATE
);

CREATE TABLE inventory_transactions (
    inventory_transaction_id UUID PRIMARY KEY,
    item_id UUID NOT NULL REFERENCES inventory_items(item_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    unit_cost NUMERIC(12, 4) NOT NULL,
    total_value NUMERIC(15, 4) NOT NULL,
    reference_document VARCHAR(100),
    transaction_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    recorded_by UUID REFERENCES app_users(user_id)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id UUID NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by_user_id UUID REFERENCES app_users(user_id),
    client_ip VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE cost_centers ADD COLUMN secondary_code VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN barcode VARCHAR(100);
ALTER TABLE ledger_accounts ADD COLUMN currency VARCHAR(10) DEFAULT 'USD';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO ledger_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON cost_centers TO ledger_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ledger_accounts TO ledger_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON transactions TO ledger_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON transaction_lines TO ledger_analyst;
GRANT SELECT ON inventory_items TO ledger_analyst;
GRANT SELECT ON audit_logs TO ledger_analyst;

GRANT SELECT ON app_users TO inventory_manager;
GRANT SELECT ON cost_centers TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_transactions TO inventory_manager;
GRANT SELECT ON ledger_accounts TO inventory_manager;

GRANT SELECT ON app_users TO audit_officer;
GRANT SELECT ON cost_centers TO audit_officer;
GRANT SELECT ON inventory_items TO audit_officer;
GRANT SELECT ON ledger_accounts TO audit_officer;
GRANT SELECT ON transactions TO audit_officer;
GRANT SELECT ON transaction_lines TO audit_officer;
GRANT SELECT ON inventory_transactions TO audit_officer;
GRANT SELECT, INSERT ON audit_logs TO audit_officer;