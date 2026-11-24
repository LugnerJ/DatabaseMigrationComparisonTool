DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE project_members (
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    query_details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@corp.com');
INSERT INTO projects (name, description, budget, start_date, manager_id) VALUES ('Alpha Project', 'Core Infrastructure', 50000.00, '2024-01-01', 1);
INSERT INTO projects (name, description, budget, start_date, manager_id) VALUES ('Beta Project', 'Frontend Refactor', 25000.00, '2024-02-01', 2);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup Database', 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Configure Networking', 2, 'OPEN');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Design System', 1, 'OPEN');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Implement UI', 3, 'OPEN');
INSERT INTO project_members (user_id, project_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (user_id, project_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO audit_logs (table_name, operation_type, query_details) VALUES ('users', 'INSERT', 'Created initial admin user');
INSERT INTO audit_logs (table_name, operation_type, query_details) VALUES ('projects', 'INSERT', 'Initialized Alpha Project');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_responsible VARCHAR(100);
INSERT INTO audit_logs (table_name, operation_type, query_details) VALUES ('schema', 'ALTER', 'Added columns to tables');
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    head_of_dept INTEGER REFERENCES users(id)
);
CREATE TABLE office_locations (
    office_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100)
);
CREATE TABLE payroll_info (
    emp_id INTEGER REFERENCES users(id),
    salary_grade INTEGER,
    tax_code VARCHAR(20)
);
CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    phone_number VARCHAR(50)
);
CREATE TABLE system_settings (
    key_name VARCHAR(100) PRIMARY KEY,
    val_data TEXT
);
INSERT INTO office_locations (city, country) VALUES ('New York', 'USA');
INSERT INTO office_locations (city, country) VALUES ('London', 'UK');
INSERT INTO system_settings (key_name, val_data) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key_name, val_data) VALUES ('max_connections', '100');
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN office_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_ref_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
INSERT INTO audit_logs (table_name, operation_type, severity_level, query_details) VALUES ('system_settings', 'UPDATE', 'LOW', 'Updated max_connections to 100');
COMMIT;