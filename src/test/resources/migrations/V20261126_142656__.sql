DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    hours_estimated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice@corp.com', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob@corp.com', 85000.00);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated) VALUES (1001, 1, 'Database Setup', 102, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated) VALUES (1002, 1, 'API Integration', 102, 60);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated) VALUES (1003, 1, 'Frontend UI', 101, 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated) VALUES (1004, 1, 'Security Audit', 101, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated) VALUES (1005, 1, 'Load Testing', 102, 30);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, assigned_at) VALUES (1, 1, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, assigned_at) VALUES (2, 1, 102, 'Backend Developer', '2023-01-05');
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (3, 'Human Resources', 150000.00, 'Building C', 'HR01');
INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (4, 'Sales', 300000.00, 'Building A', 'SL01');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, job_title) VALUES (201, 'Charlie', 'Brown', 2, 'charlie@corp.com', 75000.00, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, job_title) VALUES (202, 'Dana', 'White', 3, 'dana@corp.com', 65000.00, 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, job_title) VALUES (203, 'Eve', 'Adams', 4, 'eve@corp.com', 90000.00, 'Sales Rep');
INSERT INTO projects (project_id, project_name, start_date, status, manager_id, progress_percentage) VALUES (2, 'Brand Campaign', '2023-03-01', 'Planning', 201, 10);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (2001, 2, 'Market Research', 201, 50, 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (2002, 2, 'Ad Design', 201, 100, 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (2003, 2, 'Social Media Setup', 203, 30, 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (2004, 2, 'Copywriting', 203, 45, 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (2005, 2, 'Budget Review', 202, 10, 'Low');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, weekly_hours) VALUES (3, 2, 201, 'Project Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, weekly_hours) VALUES (4, 2, 203, 'Marketing Coordinator', 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, weekly_hours) VALUES (5, 2, 202, 'Compliance Officer', 5);
UPDATE departments SET active_flag = TRUE WHERE dept_id IN (1, 2, 3, 4);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET compliance_level = 'ISO-27001' WHERE project_id = 1;
UPDATE projects SET compliance_level = 'GDPR' WHERE project_id = 2;
UPDATE project_tasks SET dependencies_list = 'None' WHERE task_id >= 1001;
UPDATE project_assignments SET skill_level = 'Senior' WHERE emp_id = 101;
UPDATE project_assignments SET skill_level = 'Intermediate' WHERE emp_id = 102;
UPDATE project_assignments SET skill_level = 'Junior' WHERE emp_id = 203;
INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (5, 'Legal', 200000.00, 'Building C', 'LG01');
INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (6, 'Finance', 400000.00, 'Building A', 'FN01');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, job_title) VALUES (301, 'Frank', 'Sinatra', 5, 'frank@corp.com', 120000.00, 'Legal Counsel');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, job_title) VALUES (302, 'Grace', 'Hopper', 6, 'grace@corp.com', 110000.00, 'Financial Analyst');
INSERT INTO projects (project_id, project_name, start_date, status, manager_id, progress_percentage) VALUES (3, 'Compliance Review', '2023-06-01', 'Proposed', 301, 0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (3001, 3, 'Internal Review', 301, 150, 'Critical');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (3002, 3, 'Reporting', 302, 50, 'High');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, weekly_hours) VALUES (6, 3, 301, 'Counsel', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, weekly_hours) VALUES (7, 3, 302, 'Finance Advisor', 15);
UPDATE departments SET active_flag = TRUE WHERE dept_id IN (5, 6);
UPDATE employees SET phone_number = '555-9999' WHERE emp_id = 301;
UPDATE employees SET phone_number = '555-8888' WHERE emp_id = 302;
UPDATE projects SET compliance_level = 'NONE' WHERE project_id = 3;
UPDATE project_tasks SET dependencies_list = 'Legal Audit' WHERE task_id = 3002;
UPDATE project_assignments SET skill_level = 'Expert' WHERE emp_id = 301;
UPDATE project_assignments SET skill_level = 'Senior' WHERE emp_id = 302;
INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (7, 'R&D', 1000000.00, 'Building D', 'RD01');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, job_title) VALUES (401, 'Harry', 'Potter', 7, 'harry@corp.com', 150000.00, 'Lead Researcher');
INSERT INTO projects (project_id, project_name, start_date, status, manager_id, progress_percentage) VALUES (4, 'Quantum Tech', '2023-08-01', 'Proposed', 401, 0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, hours_estimated, priority_label) VALUES (4001, 4, 'Lab Testing', 401, 500, 'Critical');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, weekly_hours) VALUES (8, 4, 401, 'Principle Researcher', 40);
UPDATE departments SET active_flag = TRUE WHERE dept_id = 7;
UPDATE employees SET phone_number = '555-0000' WHERE emp_id = 401;
UPDATE projects SET compliance_level = 'SECURE' WHERE project_id = 4;
UPDATE project_tasks SET dependencies_list = 'Procurement' WHERE task_id = 4001;
UPDATE project_assignments SET skill_level = 'Master' WHERE emp_id = 401;
UPDATE employees SET is_active = TRUE WHERE emp_id > 0;
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND progress_percentage = 100;
UPDATE projects SET status = 'In Progress' WHERE project_id = 2;
UPDATE projects SET status = 'Proposed' WHERE project_id = 3;
UPDATE projects SET status = 'Proposed' WHERE project_id = 4;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE departments SET description_text = 'Core Eng' WHERE dept_id = 1;
UPDATE departments SET description_text = 'Market Dept' WHERE dept_id = 2;
UPDATE departments SET description_text = 'HR Operations' WHERE dept_id = 3;
UPDATE departments SET description_text = 'Sales Division' WHERE dept_id = 4;
UPDATE departments SET description_text = 'Legal Dept' WHERE dept_id = 5;
UPDATE departments SET description_text = 'Finance Division' WHERE dept_id = 6;
UPDATE departments SET description_text = 'R&D Lab' WHERE dept_id = 7;
UPDATE employees SET office_location = 'Bldg A' WHERE dept_id = 1;
UPDATE employees SET office_location = 'Bldg B' WHERE dept_id = 2;
UPDATE employees SET office_location = 'Bldg C' WHERE dept_id = 3;
UPDATE employees SET office_location = 'Bldg A' WHERE dept_id = 4;
UPDATE employees SET office_location = 'Bldg C' WHERE dept_id = 5;
UPDATE employees SET office_location = 'Bldg A' WHERE dept_id = 6;
UPDATE employees SET office_location = 'Bldg D' WHERE dept_id = 7;
UPDATE projects SET risk_factor = 2 WHERE project_id = 1;
UPDATE projects SET risk_factor = 3 WHERE project_id = 2;
UPDATE projects SET risk_factor = 5 WHERE project_id = 3;
UPDATE projects SET risk_factor = 10 WHERE project_id = 4;
UPDATE project_assignments SET notes = 'Primary Lead' WHERE assignment_id = 1;
UPDATE project_assignments SET notes = 'Dev Support' WHERE assignment_id = 2;
UPDATE project_assignments SET notes = 'Main Lead' WHERE assignment_id = 3;
UPDATE project_assignments SET notes = 'Marketing' WHERE assignment_id = 4;
UPDATE project_assignments SET notes = 'Audit Role' WHERE assignment_id = 5;
UPDATE project_assignments SET notes = 'Legal' WHERE assignment_id = 6;
UPDATE project_assignments SET notes = 'Analyst' WHERE assignment_id = 7;
UPDATE project_assignments SET notes = 'Head' WHERE assignment_id = 8