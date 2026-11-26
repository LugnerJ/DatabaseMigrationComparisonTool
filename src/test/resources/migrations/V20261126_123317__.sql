DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_members (
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON users TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON users TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);

INSERT INTO users (username, email, department_id, role) VALUES ('alice_pm', 'alice@company.com', 1, 'Manager');
INSERT INTO users (username, email, department_id, role) VALUES ('bob_dev', 'bob@company.com', 1, 'Developer');

INSERT INTO projects (title, owner_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'Active');
INSERT INTO projects (title, owner_id, start_date, status) VALUES ('Database Optimization', 1, '2023-06-01', 'Planning');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (1, 2, 'Setup Cluster', 1, '2023-12-31 23:59:59');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (1, 2, 'Migration Script', 2, '2023-12-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (2, 2, 'Index Analysis', 3, '2024-01-20 09:00:00');

INSERT INTO project_members (user_id, project_id, role_description) VALUES (1, 1, 'Lead Project Manager');
INSERT INTO project_members (user_id, project_id, role_description) VALUES (2, 1, 'Lead Developer');
INSERT INTO project_members (user_id, project_id, role_description) VALUES (2, 2, 'Database Lead');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);

-- Extended metadata tables for large schema footprint
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by INTEGER REFERENCES users(id),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100),
    address TEXT,
    capacity INTEGER
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    category VARCHAR(100),
    purchase_date DATE,
    cost NUMERIC(12, 2)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    updated_at TIMESTAMP
);

INSERT INTO office_locations (office_name, address, capacity) VALUES ('HQ', '123 Tech Lane', 500);
INSERT INTO inventory_items (item_name, category, purchase_date, cost) VALUES ('Server Rack', 'Hardware', '2023-01-01', 5000.00);
INSERT INTO system_settings (setting_key, setting_value, updated_at) VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, updated_at) VALUES ('max_connections', '100', CURRENT_TIMESTAMP);

ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER REFERENCES users(id);

-- Dummy updates to simulate long-running migration logic
UPDATE users SET hire_date = '2022-01-01' WHERE id = 1;
UPDATE projects SET complexity_score = 10 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;

-- Ensure schema consistency
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN region VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN serial_number VARCHAR(100);