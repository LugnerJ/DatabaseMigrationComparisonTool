DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO developer_user;
GRANT analyst_role TO analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_level SMALLINT
);

CREATE TABLE employee_departments (
    link_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    assignment_date DATE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority_score INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(20),
    assigned_by VARCHAR(50)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'HQ-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Research', 'LAB-02', 250000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Operations', 'OPS-03', 150000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Sales', 'SAL-04', 300000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Legal', 'LEG-05', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_level) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_level) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 82000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_level) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 105000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_level) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-05-05', 90000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_level) VALUES ('Edward', 'Norton', 'ed@company.com', '2023-01-01', 75000, 1);

INSERT INTO projects (project_name, department_id, start_date, priority_score) VALUES ('Cloud Migration', 1, '2023-06-01', 10);
INSERT INTO projects (project_name, department_id, start_date, priority_score) VALUES ('AI Research', 2, '2023-07-15', 9);
INSERT INTO projects (project_name, department_id, start_date, priority_score) VALUES ('Supply Chain Audit', 3, '2023-08-20', 7);
INSERT INTO projects (project_name, department_id, start_date, priority_score) VALUES ('New Market Expansion', 4, '2023-09-01', 8);

INSERT INTO project_tasks (project_id, task_title, estimated_hours, status_code) VALUES (1, 'Setup Server', 40, 'OPEN');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status_code) VALUES (1, 'Configure DNS', 10, 'OPEN');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status_code) VALUES (2, 'Data Cleaning', 120, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status_code) VALUES (3, 'Review Contracts', 30, 'PENDING');
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status_code) VALUES (4, 'Market Research', 60, 'OPEN');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE employee_departments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employee_departments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE employee_departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE employee_departments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_departments ADD COLUMN contract_type VARCHAR(20);