DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    performance_rating INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(255),
    is_billable BOOLEAN
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date DATE,
    is_lead BOOLEAN
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    event_type VARCHAR(100),
    details TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN expertise_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN affected_table VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_triggered VARCHAR(100);
INSERT INTO departments (name, budget, manager_name) VALUES ('Engineering', 500000.00, 'Alice Smith');
INSERT INTO departments (name, budget, manager_name) VALUES ('Marketing', 250000.00, 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Jane', 'Roe', 'jroe@corp.com', 'Manager');
INSERT INTO projects (name, status, priority) VALUES ('Migration V1', 'Active', 1);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Init Database', 'In Progress', 40);
INSERT INTO task_comments (comment_text, is_flagged) VALUES ('Initial migration plan set', false);
INSERT INTO audit_logs (log_level, event_type) VALUES ('INFO', 'MIGRATION_START');
UPDATE departments SET is_active = true WHERE id = 1;
UPDATE employees SET salary = 90000 WHERE id = 1;
UPDATE projects SET budget_allocated = 100000 WHERE id = 1;
UPDATE tasks SET actual_hours = 5 WHERE id = 1;
UPDATE project_assignments SET is_lead = true WHERE id = 1;
UPDATE task_comments SET sensitivity_level = 1 WHERE id = 1;
UPDATE audit_logs SET affected_table = 'employees' WHERE id = 1;