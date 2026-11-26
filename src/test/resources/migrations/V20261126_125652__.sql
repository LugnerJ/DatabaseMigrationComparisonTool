DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0,
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    employment_type VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    address_line1 VARCHAR(255),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_by INTEGER REFERENCES employees(id),
    total_budget INTEGER,
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    difficulty_level INTEGER DEFAULT 1
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL,
    notes TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    modified_by INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE time_entries ADD COLUMN location_id INTEGER;
ALTER TABLE time_entries ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000, 'New York');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Human Resources', 'HR', 100000, 'Chicago');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 200000, 'San Francisco');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SLS', 300000, 'Austin');
INSERT INTO departments (name, code, budget, location_city) VALUES ('IT Support', 'ITS', 150000, 'Boston');
INSERT INTO departments (name, code, budget, location_city) VALUES ('R&D', 'RD', 800000, 'Seattle');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Legal', 'LGL', 250000, 'Washington');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Finance', 'FIN', 400000, 'Charlotte');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Operations', 'OPS', 600000, 'Denver');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Procurement', 'PRC', 120000, 'Phoenix');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-15', 85000, 'Senior Developer');
INSERT INTO projects (name, description, status, priority) VALUES ('Alpha', 'Migrate database', 'In Progress', 1);
INSERT INTO projects (name, description, status, priority) VALUES ('Beta', 'Redesign UI', 'Planned', 2);
INSERT INTO tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 1, 'Schema Design', '2023-12-01', 40);
INSERT INTO tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 2, 'Migration Script', '2023-12-15', 30);
INSERT INTO time_entries (task_id, employee_id, work_date, hours_worked) VALUES (1, 1, '2023-11-20', 8.0);
INSERT INTO time_entries (task_id, employee_id, work_date, hours_worked) VALUES (2, 2, '2023-11-21', 7.5);
INSERT INTO task_history (task_id, previous_status, new_status, modified_by) VALUES (1, 'Backlog', 'In Progress', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');