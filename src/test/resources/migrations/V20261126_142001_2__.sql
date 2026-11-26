DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    manager_id INT REFERENCES employees(emp_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    estimated_hours INT,
    actual_hours INT,
    completion_pct INT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_assignment VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Marketing', 'Building B', 102);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Sales', 'Building C', 103);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 2, 70000);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha Migration', 'Active', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta Release', 'Planned', 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, completion_pct) VALUES (1, 'Database Schema Design', 40, 100);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, completion_pct) VALUES (1, 'Data Import', 20, 50);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, completion_pct) VALUES (2, 'UI Mockups', 30, 0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, completion_pct) VALUES (2, 'Frontend Integration', 50, 0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, completion_pct) VALUES (2, 'User Testing', 20, 0);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO project_assignments (emp_id, project_id, role_assignment, is_lead) VALUES (1, 1, 'Developer', TRUE);
INSERT INTO project_assignments (emp_id, project_id, role_assignment, is_lead) VALUES (2, 1, 'Architect', FALSE);
INSERT INTO project_assignments (emp_id, project_id, role_assignment, is_lead) VALUES (3, 2, 'Designer', TRUE);
UPDATE employees SET job_title = 'Lead Developer' WHERE emp_id = 1;
UPDATE employees SET job_title = 'System Architect' WHERE emp_id = 2;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE emp_id = 3;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Global Tech' WHERE project_id = 2;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 3;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE task_id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '14 days' WHERE task_id = 2;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '21 days' WHERE task_id = 3;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '28 days' WHERE task_id = 4;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '35 days' WHERE task_id = 5;
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Green', 'alice.green@company.com', 3, 60000, 'Sales Representative');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'White', 'charlie.white@company.com', 1, 120000, 'CTO');
INSERT INTO projects (project_name, status, priority_level, client_name) VALUES ('Gamma Research', 'Delayed', 3, 'GovLab');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, completion_pct, due_date) VALUES (3, 'Initial Research', 100, 10, CURRENT_DATE + INTERVAL '60 days');
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INT;
UPDATE departments SET floor_number = 1 WHERE dept_id = 1;
UPDATE departments SET floor_number = 2 WHERE dept_id = 2;
UPDATE departments SET floor_number = 3 WHERE dept_id = 3;
INSERT INTO project_assignments (emp_id, project_id, role_assignment) VALUES (4, 3, 'Researcher');
INSERT INTO project_assignments (emp_id, project_id, role_assignment) VALUES (5, 3, 'Supervisor');
UPDATE project_tasks SET is_flagged = TRUE WHERE project_id = 3;
UPDATE employees SET manager_id = 5 WHERE emp_id = 1;
UPDATE employees SET manager_id = 5 WHERE emp_id = 2;
UPDATE employees SET manager_id = 5 WHERE emp_id = 3;
UPDATE employees SET manager_id = 5 WHERE emp_id = 4;
UPDATE project_tasks SET actual_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 2;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 200000.00 WHERE project_id = 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN completion_pct SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
UPDATE projects SET security_classification = 'Public' WHERE priority_level = 1;
UPDATE projects SET security_classification = 'Internal' WHERE priority_level = 2;
UPDATE projects SET security_classification = 'Confidential' WHERE priority_level = 3;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
UPDATE projects SET documentation_link = 'https://docs.example.com/alpha' WHERE project_id = 1;
UPDATE projects SET documentation_link = 'https://docs.example.com/beta' WHERE project_id = 2;
UPDATE projects SET documentation_link = 'https://docs.example.com/gamma' WHERE project_id = 3;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(emp_id);
UPDATE project_tasks SET reviewer_id = 5 WHERE task_id = 1;
UPDATE project_tasks SET reviewer_id = 5 WHERE task_id = 2;
UPDATE project_tasks SET reviewer_id = 1 WHERE task_id = 3;
UPDATE project_tasks SET reviewer_id = 1 WHERE task_id = 4;
UPDATE project_tasks SET reviewer_id = 1 WHERE task_id = 5;
UPDATE project_tasks SET reviewer_id = 2 WHERE task_id = 6;
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(emp_id);
UPDATE departments SET head_of_department = 5 WHERE dept_id = 1;
UPDATE departments SET head_of_department = 3 WHERE dept_id = 2;
UPDATE departments SET head_of_department = 4 WHERE dept_id = 3;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
UPDATE employees SET emergency_contact_name = 'Jane Doe', emergency_contact_phone = '555-0101' WHERE emp_id = 1;
UPDATE employees SET emergency_contact_name = 'Bob Smith', emergency_contact_phone = '555-0102' WHERE emp_id = 2;
UPDATE employees SET emergency_contact_name = 'Alice Brown', emergency_contact_phone = '555-0103' WHERE emp_id = 3;
UPDATE employees SET emergency_contact_name = 'Charlie Green', emergency_contact_phone = '555-0104' WHERE emp_id = 4;
UPDATE employees SET emergency_contact_name = 'John White', emergency_contact_phone = '555-0105' WHERE emp_id = 5;
ALTER TABLE projects ADD COLUMN active_sprint INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_number INT DEFAULT 1;
UPDATE project_tasks SET sprint_number = 2 WHERE task_id > 3;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
UPDATE projects SET repo_url = 'git@github.com:org/alpha.git' WHERE project_id = 1;
UPDATE projects SET repo_url = 'git@github.com:org/beta.git' WHERE project_id = 2;
UPDATE projects SET repo_url = 'git@github.com:org/gamma.git' WHERE project_id = 3;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
UPDATE employees SET gender = 'Male' WHERE emp_id = 1 OR emp_id = 3 OR emp_id = 5;
UPDATE employees SET gender = 'Female' WHERE emp_id = 2 OR emp_id = 4;
ALTER TABLE departments ADD COLUMN site_access_level INT DEFAULT 1;
UPDATE departments SET site_access_level = 3 WHERE dept_id = 1;
UPDATE departments SET site_access_level = 2 WHERE dept_id = 2;
UPDATE departments SET site_access_level = 1 WHERE dept_id = 3;
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES employees(emp_id);
UPDATE projects SET owner_id = 5 WHERE project_id = 1;
UPDATE projects SET owner_id = 5 WHERE project_id = 2;
UPDATE projects SET owner_id = 1 WHERE project_id = 3;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_blocked = TRUE WHERE task_id = 5;