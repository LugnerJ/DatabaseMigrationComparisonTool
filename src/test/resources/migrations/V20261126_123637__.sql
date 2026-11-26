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
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    personal_data_json JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    meta_info JSON
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    log_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
INSERT INTO departments (name, code, budget, description) VALUES ('Engineering', 'ENG', 500000.00, 'Core software development team');
INSERT INTO departments (name, code, budget, description) VALUES ('Marketing', 'MKT', 200000.00, 'Marketing and growth');
INSERT INTO departments (name, code, budget, description) VALUES ('Human Resources', 'HR', 100000.00, 'Employee management');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, is_manager) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, is_manager) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 80000.00, FALSE);
INSERT INTO projects (title, start_date, manager_id, status, priority, budget_allocated) VALUES ('Migration Alpha', '2023-06-01', 1, 'In Progress', 2, 50000.00);
INSERT INTO projects (title, start_date, manager_id, status, priority, budget_allocated) VALUES ('Data Warehouse', '2023-09-10', 1, 'Planning', 1, 120000.00);
INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-12-01 17:00:00+00', 'completed', 40);
INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Database Refactor', 2, '2024-01-15 17:00:00+00', 'in-progress', 80);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'The schema design is finalized');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Starting the refactoring process');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO audit_logs (table_name, action_type, performed_by, severity_level) VALUES ('projects', 'INSERT', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, performed_by, severity_level) VALUES ('tasks', 'UPDATE', 'bob@company.com', 'DEBUG');
ALTER TABLE departments ADD COLUMN IF NOT EXISTS version INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);