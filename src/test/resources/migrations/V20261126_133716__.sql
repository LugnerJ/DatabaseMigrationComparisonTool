DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    established_date DATE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email_address VARCHAR(255),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_branches TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;

GRANT SELECT ON TABLE company_branches TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employee_details TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

ALTER TABLE company_branches ADD COLUMN branch_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN status_active BOOLEAN;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO company_branches (branch_id, branch_name, location_city, established_date, branch_code) VALUES (1, 'Headquarters', 'New York', '2000-01-01', 'HQ01');
INSERT INTO company_branches (branch_id, branch_name, location_city, established_date, branch_code) VALUES (2, 'West Branch', 'Seattle', '2010-05-15', 'WB02');

INSERT INTO departments (dept_id, dept_name, branch_id, budget, internal_code) VALUES (10, 'Development', 1, 500000.00, 'DEV01');
INSERT INTO departments (dept_id, dept_name, branch_id, budget, internal_code) VALUES (20, 'Sales', 1, 300000.00, 'SAL01');

INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary, status_active) VALUES (101, 'John', 'Doe', 10, 'john.doe@company.com', '2020-01-01', 90000, TRUE);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email_address, hire_date, salary, status_active) VALUES (102, 'Jane', 'Smith', 10, 'jane.smith@company.com', '2021-03-12', 95000, TRUE);

INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, project_status) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, project_status) VALUES (501, 'Database Refactor', '2024-01-01', '2024-06-30', 102, 'PLANNING');

INSERT INTO project_members (member_id, project_id, emp_id, role_description, joined_date) VALUES (1, 500, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, joined_date) VALUES (2, 500, 102, 'Senior Developer', '2023-01-05');

INSERT INTO project_tasks (task_id, project_id, task_title, priority_level, assigned_to, is_completed, estimated_hours) VALUES (1001, 500, 'Setup Server', 1, 101, FALSE, 20);
INSERT INTO project_tasks (task_id, project_id, task_title, priority_level, assigned_to, is_completed, estimated_hours) VALUES (1002, 500, 'Write API', 2, 102, FALSE, 40);

ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'PENDING';
ALTER TABLE company_branches ALTER COLUMN branch_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN email_address SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;