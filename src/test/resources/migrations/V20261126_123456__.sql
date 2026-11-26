DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    completion_percentage INTEGER,
    task_notes TEXT,
    created_by VARCHAR(100)
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2),
    description TEXT,
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assignment_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user_01;

GRANT SELECT ON departments TO application_user_02;
GRANT SELECT ON employees TO application_user_02;
GRANT SELECT ON projects TO application_user_02;
GRANT SELECT ON tasks TO application_user_02;
GRANT SELECT ON time_entries TO application_user_02;
GRANT SELECT ON project_assignments TO application_user_02;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, '2019-05-20');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 2, 60000, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Emily', 'Davis', 'emily.davis@corp.com', 3, 75000, '2022-07-01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Michael', 'Wilson', 'michael.wilson@corp.com', 4, 80000, '2020-11-12');

INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Cloud Migration', 'Migrate servers to AWS', '2023-01-01', 50000, 'In Progress');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('New Website', 'Redesign customer portal', '2023-02-15', 30000, 'Planning');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('HR Automation', 'Automate payroll', '2023-03-01', 20000, 'Completed');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Annual Campaign', 'Holiday market push', '2023-09-01', 100000, 'Not Started');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Tax Audit', 'Prepare finance records', '2023-10-01', 15000, 'In Progress');

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Deploy EC2', 2, '2023-02-15', 80);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Design Mockups', 4, '2023-03-01', 20);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'Review Payroll', 3, '2023-04-01', 15);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (4, 'Ad Copywriting', 4, '2023-09-15', 30);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN approved_by INTEGER;
ALTER TABLE time_entries ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN location_log VARCHAR(100);
ALTER TABLE time_entries ADD COLUMN device_id VARCHAR(100);
ALTER TABLE time_entries ADD COLUMN entry_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_effective_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_effective_date DATE;