DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Design', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (name, status, priority) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Design', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Data Import', 40);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'Starting schema design', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('departments', 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin');
INSERT INTO audit_logs (table_name, operation, user_context) VALUES ('schema_updates', 'ALTER', 'system_admin')