DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employee_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INT,
    purchase_date DATE
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    task_description TEXT,
    priority INT,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    action_type VARCHAR(50),
    log_timestamp TIMESTAMP
);

ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN seniority_level INT;
ALTER TABLE employees ADD COLUMN department_code CHAR(10);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_project_id INT;

ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN sponsor_department INT;
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE projects ADD COLUMN required_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;

ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN performance_rating FLOAT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(100);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 150000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'ajohnson@corp.com', 2, '2019-07-20', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bbrown@corp.com', 3, '2022-01-10', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 2, '2023-05-05', 75000);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Upgrade', '2024-02-01', '2024-06-01', 'Planning');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Customer Portal', '2024-03-01', '2024-09-01', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Security Audit', '2024-04-01', '2024-05-01', 'Completed');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Employee Training', '2024-06-01', '2024-07-01', 'Pending');