DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT,
    office_phone VARCHAR(50),
    personal_email VARCHAR(255)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    tags TEXT[]
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(50)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON tasks TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 2000000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_score) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 4.8);
INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_score) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, 4.2);
INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_score) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000, 3.9);
INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_score) VALUES ('Diana', 'Miller', 'diana@company.com', 3, 75000, 4.5);
INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_score) VALUES ('Edward', 'Wilson', 'edward@company.com', 4, 65000, 3.5);

INSERT INTO tasks (title, description, priority, assigned_to, status, tags) VALUES ('Database Migration', 'Migrate the legacy schema to PG 16', 1, 1, 'In Progress', ARRAY['backend', 'database']);
INSERT INTO tasks (title, description, priority, assigned_to, status, tags) VALUES ('User Onboarding', 'Setup new hire accounts', 2, 3, 'Pending', ARRAY['admin', 'hr']);
INSERT INTO tasks (title, description, priority, assigned_to, status, tags) VALUES ('Marketing Campaign', 'Launch Q4 ad campaign', 1, 4, 'Planning', ARRAY['marketing', 'sales']);
INSERT INTO tasks (title, description, priority, assigned_to, status, tags) VALUES ('Performance Review', 'Finalize engineering reports', 3, 2, 'In Progress', ARRAY['management']);
INSERT INTO tasks (title, description, priority, assigned_to, status, tags) VALUES ('Budget Audit', 'Clean financial records', 2, 5, 'Completed', ARRAY['finance']);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100)
);

INSERT INTO audit_log (event_name, actor_name) VALUES ('Schema Initialization', 'System Admin');
INSERT INTO audit_log (event_name, actor_name) VALUES ('Role Creation', 'System Admin');
INSERT INTO audit_log (event_name, actor_name) VALUES ('Permission Assignment', 'System Admin');

UPDATE employees SET salary = salary * 1.05 WHERE performance_score > 4.5;
UPDATE tasks SET status = 'Completed' WHERE status = 'Pending' AND due_date < CURRENT_TIMESTAMP;
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';

-- Dummy index growth block
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_proj_code ON project_assignments(project_code);

-- Final padding for constraints
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN verification_code UUID DEFAULT gen_random_uuid();
ALTER TABLE departments ADD COLUMN region VARCHAR(100);