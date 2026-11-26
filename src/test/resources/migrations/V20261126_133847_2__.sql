DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location_code INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    years_of_service INTEGER DEFAULT 0,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000, 102);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 105000, 'Engineering Manager');

INSERT INTO projects (name, start_date, end_date, budget_allocated, department_id, status) 
VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 200000, 1, 'in-progress');

INSERT INTO project_tasks (project_id, employee_id, task_name, deadline, estimated_hours, complexity_score) 
VALUES (1, 1, 'Architecture Design', '2024-03-01', 40, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;

INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 300000, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 250000, 104);
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 400000, 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Alice', 'Brown', 'alice.b@company.com', 2, 80000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Bob', 'White', 'bob.w@company.com', 3, 90000, 'Financial Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, 85000, 'Ops Coordinator');

INSERT INTO project_tasks (project_id, employee_id, task_name, deadline, estimated_hours, complexity_score) 
VALUES (1, 2, 'Vendor Review', '2024-04-01', 20, 3);
INSERT INTO project_tasks (project_id, employee_id, task_name, deadline, estimated_hours, complexity_score) 
VALUES (1, 1, 'Code Refactor', '2024-05-01', 120, 8);

ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Project Lead');