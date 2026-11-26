DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    role_title VARCHAR(50),
    performance_score INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 5000000, 'Building A', 'Software Development');
INSERT INTO departments (name, budget, location, description) VALUES ('Marketing', 2000000, 'Building B', 'Market Expansion');
INSERT INTO departments (name, budget, location, description) VALUES ('Human Resources', 500000, 'Building C', 'Talent Acquisition');
INSERT INTO departments (name, budget, location, description) VALUES ('Operations', 3000000, 'Building D', 'Infrastructure');
INSERT INTO departments (name, budget, location, description) VALUES ('Finance', 1000000, 'Building E', 'Treasury');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@corp.com', '2020-01-15', 95000, 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@corp.com', '2021-03-22', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (2, 'Charlie', 'Davis', 'charlie@corp.com', '2019-07-10', 70000, 'Analyst');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (3, 'Diana', 'Prince', 'diana@corp.com', '2022-05-05', 65000, 'Manager');

INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (2, 'Q3 Campaign', '2023-06-01', 'Planning', 2);

INSERT INTO tasks (project_id, assigned_to, title, severity_rank) VALUES (1, 1, 'Setup Kubernetes', 1);
INSERT INTO tasks (project_id, assigned_to, title, severity_rank) VALUES (1, 2, 'Database Schema Update', 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting environment setup', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Blocker found in VPC', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Pending approval from DevOps', 2);

INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering dept');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee Alice');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Tech Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Backend Dev', 80);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ALTER COLUMN manager_name SET DEFAULT 'TBD';
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE audit_logs ALTER COLUMN severity SET DEFAULT 'INFO';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'GENERAL';
ALTER TABLE tasks ADD COLUMN estimated_points INTEGER;
ALTER TABLE tasks ALTER COLUMN estimated_points SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ALTER COLUMN address SET DEFAULT 'Not provided';
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ALTER COLUMN region SET DEFAULT 'Global';
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ALTER COLUMN budget_limit SET DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_index FLOAT;
ALTER TABLE tasks ALTER COLUMN complexity_index SET DEFAULT 1.0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ALTER COLUMN emergency_contact SET DEFAULT 'N/A';
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_logs ALTER COLUMN request_id SET DEFAULT '0';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ALTER COLUMN client_name SET DEFAULT 'Internal';
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE tasks ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ALTER COLUMN skill_level SET DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE departments ALTER COLUMN head_of_dept SET DEFAULT 'TBD';
ALTER TABLE project_assignments ADD COLUMN status_tag VARCHAR(20);
ALTER TABLE project_assignments ALTER COLUMN status_tag SET DEFAULT 'ACTIVE'