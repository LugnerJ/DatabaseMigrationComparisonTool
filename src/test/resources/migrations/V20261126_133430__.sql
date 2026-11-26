DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    role_type VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    status VARCHAR(50),
    metadata_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    sentiment_score REAL,
    is_flagged BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_role VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_type) 
VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Lead');
INSERT INTO projects (title, description, start_date, manager_id, priority_level, status) 
VALUES ('Apollo', 'Launch new infrastructure', '2023-01-01', 1, 1, 'In Progress');
INSERT INTO tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, complexity_score) 
VALUES (1, 1, 'Initial Setup', 'Initialize server environment', '2023-02-01 10:00:00', 20, 5);
INSERT INTO task_comments (task_id, author_id, content, sentiment_score) 
VALUES (1, 1, 'Everything looks good so far.', 0.85);
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) 
VALUES ('projects', 1, 'CREATE', 'system_admin', 'Project initialized by automation');
INSERT INTO project_assignments (project_id, employee_id, assignment_role, allocation_percentage, start_date) 
VALUES (1, 1, 'Manager', 100, '2023-01-01');
ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_type) 
VALUES (3, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-01', 95000, 'Senior');
INSERT INTO projects (title, description, start_date, manager_id, priority_level, status) 
VALUES ('Budget Optim', 'Optimize financial flows', '2023-03-01', 2, 2, 'Planning');
INSERT INTO tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, complexity_score) 
VALUES (2, 2, 'Data Audit', 'Review ledger entries', '2023-04-01 12:00:00', 40, 8);
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details, severity_level) 
VALUES ('projects', 2, 'CREATE', 'system_admin', 'Finance project setup', 1);