DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS department_config;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS api_keys;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE department_config (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10),
    head_of_dept_id INTEGER
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    join_date DATE DEFAULT CURRENT_DATE,
    region_code VARCHAR(5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    manager_id INTEGER,
    dept_id INTEGER REFERENCES department_config(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    billing_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    tax_rate NUMERIC(5, 2),
    currency_code VARCHAR(3) DEFAULT 'USD'
);

CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    description TEXT,
    quantity INTEGER,
    unit_price NUMERIC(15, 2)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    log_message TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_affected VARCHAR(100),
    action_performed VARCHAR(50),
    user_identity VARCHAR(255),
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    secret_key TEXT,
    is_revoked BOOLEAN DEFAULT FALSE,
    last_used TIMESTAMP
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_category_id INTEGER,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_assigned VARCHAR(50)
);

DROP ROLE IF EXISTS app_user_read;
CREATE ROLE app_user_read;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

DROP ROLE IF EXISTS app_user_write;
CREATE ROLE app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

DROP USER IF EXISTS web_application_service;
CREATE USER web_application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_write TO web_application_service;

DROP USER IF EXISTS reporting_service;
CREATE USER reporting_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_read TO reporting_service;

ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN priority_weight FLOAT DEFAULT 1.0;
ALTER TABLE invoices ADD COLUMN payment_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE api_keys ADD COLUMN created_by VARCHAR(100);
ALTER TABLE invoice_items ADD COLUMN discount_applied NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE category_metadata ADD COLUMN slug VARCHAR(150);

INSERT INTO users_auth (username, email_address, hashed_password) VALUES ('admin', 'admin@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO department_config (dept_name, budget_limit) VALUES ('Engineering', 500000.00);
INSERT INTO department_config (dept_name, budget_limit) VALUES ('Marketing', 250000.00);
INSERT INTO category_metadata (category_name, slug) VALUES ('Software', 'software-cat');
INSERT INTO category_metadata (category_name, slug) VALUES ('Hardware', 'hardware-cat');
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('INFO', 'System initialized successfully', 'LOW');
INSERT INTO customers (full_name, contact_email) VALUES ('Global Corp', 'contact@globalcorp.com');
INSERT INTO projects (project_name, dept_id) VALUES ('Migration Project', 1);

CREATE INDEX idx_users_email ON users_auth(email_address);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_invoice_date ON invoices(billing_date);
CREATE INDEX idx_log_severity ON system_logs(severity_level);
CREATE INDEX idx_task_priority ON project_tasks(priority_level);
CREATE INDEX idx_customer_email ON customers(contact_email);
CREATE INDEX idx_audit_table ON audit_trails(table_affected);
CREATE INDEX idx_api_key_secret ON api_keys(secret_key);
CREATE INDEX idx_invoice_items_inv ON invoice_items(invoice_id);
CREATE INDEX idx_project_members_usr ON project_members(user_id);
CREATE INDEX idx_cat_slug ON category_metadata(slug);
CREATE INDEX idx_dept_name ON department_config(dept_name);
CREATE INDEX idx_invoice_customer ON invoices(customer_id);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_users_username ON users_auth(username);
CREATE INDEX idx_logs_timestamp ON system_logs(occurred_at);
CREATE INDEX idx_audit_timestamp ON audit_trails(timestamp_recorded);
CREATE INDEX idx_api_client ON api_keys(client_name);
CREATE INDEX idx_category_parent ON category_metadata(parent_category_id);