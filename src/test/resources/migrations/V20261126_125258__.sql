DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS category_mappings;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_metadata (
    meta_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    metadata_key VARCHAR(100),
    metadata_value TEXT,
    updated_at TIMESTAMP
);

CREATE TABLE client_contacts (
    client_id INTEGER PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(100),
    phone_number VARCHAR(20),
    account_status VARCHAR(50)
);

CREATE TABLE vendor_contracts (
    contract_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    contract_value NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE inventory_items (
    item_id INTEGER PRIMARY KEY,
    sku VARCHAR(50),
    item_name VARCHAR(255),
    stock_count INTEGER,
    last_restock_date DATE
);

CREATE TABLE category_mappings (
    map_id INTEGER PRIMARY KEY,
    category_code VARCHAR(10),
    category_description TEXT,
    is_active BOOLEAN
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_metadata TO app_admin;
GRANT ALL PRIVILEGES ON TABLE client_contacts TO app_admin;
GRANT ALL PRIVILEGES ON TABLE vendor_contracts TO app_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_items TO app_admin;
GRANT ALL PRIVILEGES ON TABLE category_mappings TO app_admin;

GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE tasks TO data_analyst;
GRANT SELECT ON TABLE project_assignments TO data_analyst;
GRANT SELECT ON TABLE audit_logs TO data_analyst;
GRANT SELECT ON TABLE inventory_items TO data_analyst;

ALTER TABLE departments ALTER COLUMN dept_name SET STORAGE EXTENDED;
ALTER TABLE employees ALTER COLUMN email SET STORAGE MAIN;
ALTER TABLE tasks ALTER COLUMN description SET STORAGE EXTERNAL;
ALTER TABLE project_assignments ALTER COLUMN notes SET STORAGE EXTENDED;
ALTER TABLE audit_logs ALTER COLUMN details SET STORAGE EXTERNAL;
ALTER TABLE project_metadata ALTER COLUMN metadata_value SET STORAGE EXTERNAL;
ALTER TABLE client_contacts ALTER COLUMN company_name SET STORAGE MAIN;
ALTER TABLE vendor_contracts ALTER COLUMN vendor_name SET STORAGE MAIN;
ALTER TABLE inventory_items ALTER COLUMN item_name SET STORAGE MAIN;
ALTER TABLE category_mappings ALTER COLUMN category_description SET STORAGE EXTERNAL;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocated) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocated) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 2, '2021-03-10', 70000.00);
INSERT INTO tasks (task_id, title, description, assigned_to, priority, deadline) VALUES (1, 'Database Migration', 'Migrate production databases', 101, 1, '2024-12-31 23:59:59');
INSERT INTO tasks (task_id, title, description, assigned_to, priority, deadline) VALUES (2, 'Marketing Campaign', 'Launch Q4 ad campaign', 102, 2, '2024-11-15 17:00:00');