DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    bio TEXT,
    preferences TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    total_amount NUMERIC(15, 2) NOT NULL,
    issue_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE invoice_items (
    id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(id),
    description TEXT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL
);

CREATE TABLE user_sessions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    token VARCHAR(512) NOT NULL,
    expires_at TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    affected_id INTEGER,
    performed_by VARCHAR(255),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

INSERT INTO users (username, email, account_balance) VALUES ('admin_root', 'root@system.local', 99999.99);
INSERT INTO profiles (user_id, bio) VALUES (1, 'System Administrator account profile initialized');
INSERT INTO invoices (user_id, total_amount, issue_date, status) VALUES (1, 150.50, '2023-10-01', 'paid');
INSERT INTO invoice_items (invoice_id, description, quantity, unit_price) VALUES (1, 'Server Hosting Fee', 1, 150.50);

INSERT INTO audit_logs (action_type, table_name, affected_id, performed_by) VALUES 
('INITIALIZE', 'users', 1, 'system'),
('INITIALIZE', 'invoices', 1, 'system'),
('INITIALIZE', 'profiles', 1, 'system'),
('GRANT_PERMISSIONS', 'users', 1, 'system'),
('GRANT_PERMISSIONS', 'profiles', 1, 'system'),
('GRANT_PERMISSIONS', 'invoices', 1, 'system'),
('GRANT_PERMISSIONS', 'invoice_items', 1, 'system'),
('GRANT_PERMISSIONS', 'user_sessions', 1, 'system'),
('GRANT_PERMISSIONS', 'audit_logs', 1, 'system'),
('CREATE_USER', 'auth', 1, 'system'),
('SETUP_COMPLETE', 'database', 0, 'system');