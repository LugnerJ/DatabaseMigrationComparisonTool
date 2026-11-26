DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS maintenance_schedules;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS inventory_items;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    key VARCHAR(255) UNIQUE,
    value TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE maintenance_schedules (
    schedule_id SERIAL PRIMARY KEY,
    description VARCHAR(500),
    scheduled_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    technician_name VARCHAR(255)
);

CREATE TABLE vendors (
    vendor_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_email VARCHAR(255),
    service_type VARCHAR(100),
    rating INTEGER
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    stock_count INTEGER,
    reorder_level INTEGER,
    last_restock_date DATE
);

CREATE TABLE dummy_table_01 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_02 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_03 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_04 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_05 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_06 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_07 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_08 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_09 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_10 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_11 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_12 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_13 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_14 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_15 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_16 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_17 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_18 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_19 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_20 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_21 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_22 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_23 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_24 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_25 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_26 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_27 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_28 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_29 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_30 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_31 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_32 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_33 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_34 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_35 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_36 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_37 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_38 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_39 (id SERIAL, data TEXT);
CREATE TABLE dummy_table_40 (id SERIAL, data TEXT);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_configurations TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON maintenance_schedules TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON vendors TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO app_user_admin;

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
GRANT SELECT ON audit_logs TO app_user_read;
GRANT SELECT ON system_configurations TO app_user_read;
GRANT SELECT ON maintenance_schedules TO app_user_read;
GRANT SELECT ON vendors TO app_user_read;
GRANT SELECT ON inventory_items TO app_user_read;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DPT-000';
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45) DEFAULT '0.0.0.0';
ALTER TABLE system_configurations ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE maintenance_schedules ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE vendors ADD COLUMN rating_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE inventory_items ADD COLUMN warehouse_location VARCHAR(100) DEFAULT 'Zone A';