DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INT,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority INT,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    complexity INT,
    notes TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    allocated_hours INT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    entity_id INT,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_id INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Building B', 100000.00, 'HR-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building C', 250000.00, 'MKT-01');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000);

INSERT INTO projects (name, start_date, manager_id, priority, budget_estimate) VALUES ('Cloud Migration', '2023-01-01', 1, 1, 50000);
INSERT INTO projects (name, start_date, manager_id, priority, budget_estimate) VALUES ('Website Redesign', '2023-02-01', 1, 2, 20000);

INSERT INTO tasks (project_id, assigned_to, title, complexity, status) VALUES (1, 1, 'Setup AWS', 5, 'in_progress');
INSERT INTO tasks (project_id, assigned_to, title, complexity, status) VALUES (1, 2, 'Refactor Auth', 8, 'open');
INSERT INTO tasks (project_id, assigned_to, title, complexity, status) VALUES (2, 2, 'Design Mockups', 3, 'completed');

INSERT INTO project_assignments (project_id, employee_id, role, allocated_hours) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (project_id, employee_id, role, allocated_hours) VALUES (1, 2, 'Developer', 120);

INSERT INTO audit_logs (event_name, entity_id, performed_by) VALUES ('User Created', 1, 'admin');
INSERT INTO audit_logs (event_name, entity_id, performed_by) VALUES ('Project Created', 1, 'admin');

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT true;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;

INSERT INTO audit_logs (event_name, entity_id, performed_by) VALUES ('Schema Migration 1', 0, 'system');
INSERT INTO audit_logs (event_name, entity_id, performed_by) VALUES ('Schema Migration 2', 0, 'system');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET budget_estimate = budget_estimate + 10000 WHERE priority = 1;
UPDATE tasks SET status = 'completed' WHERE title = 'Setup AWS';

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;