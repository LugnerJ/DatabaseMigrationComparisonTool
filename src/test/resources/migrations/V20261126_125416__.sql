DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    performance_score INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employee_profiles(emp_id),
    total_estimated_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_emp_id INTEGER REFERENCES employee_profiles(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rating INTEGER,
    feedback_notes TEXT,
    updated_at TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (3, 'Finance', 'Building C', 300000.00);

INSERT INTO employee_profiles (emp_id, first_name, last_name, dept_id, email, hire_date, performance_score) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com', '2020-01-15', 95);
INSERT INTO employee_profiles (emp_id, first_name, last_name, dept_id, email, hire_date, performance_score) VALUES (102, 'Bob', 'Jones', 1, 'bob@company.com', '2021-03-22', 88);
INSERT INTO employee_profiles (emp_id, first_name, last_name, dept_id, email, hire_date, performance_score) VALUES (103, 'Charlie', 'Brown', 2, 'charlie@company.com', '2019-11-05', 92);

INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, total_estimated_hours, priority_level) VALUES (500, 'Data Warehouse Migration', '2023-05-01', 101, 1200, 1);
INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, total_estimated_hours, priority_level) VALUES (501, 'Employee Portal Upgrade', '2023-06-15', 103, 400, 2);

INSERT INTO project_members (project_id, emp_id, role_description, assigned_date) VALUES (500, 101, 'Technical Lead', '2023-05-01');
INSERT INTO project_members (project_id, emp_id, role_description, assigned_date) VALUES (500, 102, 'Developer', '2023-05-01');
INSERT INTO project_members (project_id, emp_id, role_description, assigned_date) VALUES (501, 103, 'Project Coordinator', '2023-06-15');

INSERT INTO project_tasks (project_id, task_description, assigned_to_emp_id, due_date, severity_rating) VALUES (500, 'Schema design', 101, '2023-05-15 17:00:00', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to_emp_id, due_date, severity_rating) VALUES (500, 'ETL pipeline implementation', 102, '2023-06-01 17:00:00', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to_emp_id, due_date, severity_rating) VALUES (501, 'Requirement gathering', 103, '2023-06-20 17:00:00', 3);

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employee_profiles ADD COLUMN remote_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);