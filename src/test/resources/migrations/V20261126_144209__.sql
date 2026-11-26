DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    status VARCHAR(20),
    performance_score INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    budget_allocated INTEGER,
    is_urgent BOOLEAN,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(50),
    severity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP,
    is_private BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE,
    contribution_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_tax_id VARCHAR(50);

INSERT INTO departments (dept_id, dept_name, location, budget, established_date, manager_name, is_active, office_code, regional_headquarters, annual_tax_id) VALUES (1, 'Engineering', 'New York', 5000000.00, '2020-01-01', 'Alice Smith', TRUE, 'NY-001', 'North American HQ', 'TX-9988');
INSERT INTO departments (dept_id, dept_name, location, budget, established_date, manager_name, is_active, office_code, regional_headquarters, annual_tax_id) VALUES (2, 'HR', 'London', 1200000.00, '2019-05-15', 'Bob Jones', TRUE, 'LDN-05', 'European HQ', 'TX-7744');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status, performance_score, phone_number, middle_name, emergency_contact, clearance_level, active_project_count) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2021-02-01', 95000, 1, 'Senior Engineer', 'Active', 5, '555-0101', 'Quincy', 'Jane Doe', 'Level 3', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status, performance_score, phone_number, middle_name, emergency_contact, clearance_level, active_project_count) VALUES (102, 'Sara', 'Conner', 'sara.c@corp.com', '2022-03-10', 88000, 1, 'Systems Analyst', 'Active', 4, '555-0102', 'Louise', 'Kyle Reese', 'Level 2', 1);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, is_urgent, project_lead_id, department_id, description, progress_percentage, risk_assessment_score, compliance_flag) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'High', 150000, TRUE, 101, 1, 'Migrating on-prem servers to AWS.', 45, 2, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, is_urgent, project_lead_id, department_id, description, progress_percentage, risk_assessment_score, compliance_flag) VALUES (5002, 'New Hiring Portal', '2023-06-01', '2023-11-01', 'Medium', 75000, FALSE, 102, 2, 'New web portal for applicants.', 10, 1, FALSE);

INSERT INTO tasks (task_id, project_id, title, assigned_to, due_date, is_completed, estimated_hours, actual_hours, task_category, severity_level, dependency_task_id, version_number) VALUES (9001, 5001, 'Setup VPC', 101, '2023-02-01', TRUE, 40, 42, 'Infrastructure', 3, NULL, 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to, due_date, is_completed, estimated_hours, actual_hours, task_category, severity_level, dependency_task_id, version_number) VALUES (9002, 5001, 'Configure S3', 102, '2023-03-01', FALSE, 20, 5, 'Storage', 2, 9001, 1);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at, is_private, reaction_count) VALUES (1, 9001, 101, 'Completed with minor issues.', '2023-02-05 10:00:00', FALSE, 5);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at, is_private, reaction_count) VALUES (2, 9002, 102, 'Waiting for security approval.', '2023-02-06 14:30:00', TRUE, 0);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date, contribution_percentage) VALUES (1, 5001, 101, 'Lead Architect', '2023-01-01', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date, contribution_percentage) VALUES (2, 5001, 102, 'Documentation Expert', '2023-01-15', 50);

GRANT manager_role TO analyst_user;
REVOKE ALL ON tasks FROM analyst_user;
GRANT SELECT ON tasks TO analyst_user;
REVOKE INSERT ON task_comments FROM analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN budget_allocated TO project_budget;
ALTER TABLE tasks RENAME COLUMN task_category TO category_tag;
ALTER TABLE departments RENAME COLUMN office_code TO internal_code;
ALTER TABLE task_comments RENAME COLUMN comment_text TO content_body;

UPDATE employees SET status = 'Retired' WHERE performance_score < 2;
UPDATE projects SET is_urgent = FALSE WHERE progress_percentage > 80;
UPDATE tasks SET actual_hours = actual_hours + 5 WHERE is_completed = FALSE;
UPDATE departments SET budget = budget * 1.05 WHERE is_active = TRUE;
UPDATE task_comments SET reaction_count = reaction_count + 1 WHERE author_id = 101;

DELETE FROM project_assignments WHERE assignment_id = 2;
DELETE FROM task_comments WHERE comment_id = 2;
DELETE FROM tasks WHERE task_id = 9002;
DELETE FROM employees WHERE status = 'Terminated';

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status, performance_score, phone_number, middle_initial, emergency_contact, clearance_level, active_project_count) VALUES (103, 'Charlie', 'Day', 'c.day@corp.com', '2023-08-01', 65000, 2, 'HR Coordinator', 'Active', 3, '555-0103', 'R', 'Frank Reynolds', 'Level 1', 0);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, project_budget, is_urgent, project_lead_id, department_id, description, progress_percentage, risk_assessment_score, compliance_flag) VALUES (5003, 'Office Renovation', '2023-09-01', '2023-12-01', 'Low', 20000, FALSE, 103, 2, 'Painting walls.', 0, 0, FALSE);

COMMIT;