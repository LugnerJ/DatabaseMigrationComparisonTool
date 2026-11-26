DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_code VARCHAR(50),
    head_of_department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    cost_center VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    task_priority VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_assignment DATE,
    end_assignment DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_city, budget_code, head_of_department) VALUES (1, 'Engineering', 'Berlin', 'BUD-001', 'Dr. Schmidt');
INSERT INTO departments (dept_id, dept_name, location_city, budget_code, head_of_department) VALUES (2, 'Sales', 'Munich', 'BUD-002', 'Ms. Weber');
INSERT INTO departments (dept_id, dept_name, location_city, budget_code, head_of_department) VALUES (3, 'HR', 'Hamburg', 'BUD-003', 'Mr. Fischer');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'j.doe@company.com', 85000.00, 'Senior Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'j.smith@company.com', 92000.00, 'Tech Lead');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (103, 2, 'Alice', 'Brown', 'a.brown@company.com', 75000.00, 'Sales Manager');

INSERT INTO projects (proj_id, proj_name, status, priority_level, manager_id) VALUES (500, 'Cloud Migration', 'In Progress', 1, 102);
INSERT INTO projects (proj_id, proj_name, status, priority_level, manager_id) VALUES (501, 'CRM Upgrade', 'Planned', 2, 103);

INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, completion_percentage, task_priority) VALUES (1001, 500, 'Setup Kubernetes', 101, 60, 'High');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, completion_percentage, task_priority) VALUES (1002, 500, 'Database Schema Mig', 102, 30, 'High');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, completion_percentage, task_priority) VALUES (1003, 501, 'User Training', 103, 0, 'Medium');

ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

COMMENT ON TABLE departments IS 'Stores organization structure data';
COMMENT ON TABLE employees IS 'Stores staff contact and payroll data';
COMMENT ON TABLE projects IS 'Tracks high-level business initiatives';
COMMENT ON TABLE project_tasks IS 'Granular work items for projects';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to project roles';

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (5001, 500, 101, 'Backend', 160);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (5002, 500, 102, 'Architect', 80);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hours_allocated) VALUES (5003, 501, 103, 'Lead', 40);

UPDATE employees SET seniority_years = 5 WHERE emp_id = 101;
UPDATE employees SET seniority_years = 8 WHERE emp_id = 102;
UPDATE employees SET seniority_years = 3 WHERE emp_id = 103;

UPDATE projects SET internal_code = 'CP-A' WHERE proj_id = 500;
UPDATE projects SET internal_code = 'CRM-B' WHERE proj_id = 501;

UPDATE departments SET internal_contact = 'admin@company.com' WHERE dept_id = 1;
UPDATE departments SET internal_contact = 'sales-lead@company.com' WHERE dept_id = 2;
UPDATE departments SET internal_contact = 'hr-lead@company.com' WHERE dept_id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 1003;

UPDATE project_assignments SET notes = 'Primary dev' WHERE assignment_id = 5001;
UPDATE project_assignments SET notes = 'Reviewer' WHERE assignment_id = 5002;
UPDATE project_assignments SET notes = 'Facilitator' WHERE assignment_id = 5003;

GRANT manager_role TO analyst_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO analyst_user;