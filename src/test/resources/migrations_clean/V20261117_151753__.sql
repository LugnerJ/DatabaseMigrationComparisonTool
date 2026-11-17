DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(50),
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_score INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;

GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE employees TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE project_members TO data_analyst_user;
GRANT SELECT ON TABLE project_tasks TO data_analyst_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) 
VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 'Senior Engineer', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) 
VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', 'Marketing Lead', 88000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, dept_id) 
VALUES ('Alice', 'Johnson', 'alice.j@company.com', '2021-03-10', 'HR Specialist', 65000, 3);

INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_score, status) 
VALUES ('Migration to Cloud', '2023-01-01', '2023-12-31', 1, 10, 'in_progress');
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_score, status) 
VALUES ('Global Campaign', '2023-06-01', '2024-06-01', 2, 8, 'planned');

INSERT INTO project_members (proj_id, emp_id, role_assigned, hours_allocated) VALUES (1, 1, 'Lead', 1000);
INSERT INTO project_members (proj_id, emp_id, role_assigned, hours_allocated) VALUES (2, 2, 'Coordinator', 500);

INSERT INTO project_tasks (proj_id, task_description, deadline, assigned_to, estimated_effort_hours) 
VALUES (1, 'Database Schema Redesign', '2023-05-01 17:00:00', 1, 120);
INSERT INTO project_tasks (proj_id, task_description, deadline, assigned_to, estimated_effort_hours) 
VALUES (1, 'Server Provisioning', '2023-06-01 17:00:00', 1, 40);
INSERT INTO project_tasks (proj_id, task_description, deadline, assigned_to, estimated_effort_hours) 
VALUES (2, 'Market Research', '2023-07-01 17:00:00', 2, 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;