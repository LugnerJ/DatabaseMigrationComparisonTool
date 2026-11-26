DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_title VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'Building A', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'Building D', 400000.00, CURRENT_TIMESTAMP);
INSERT INTO employee_details VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 1, 85000, TRUE);
INSERT INTO employee_details VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2019-03-22', 1, 92000, TRUE);
INSERT INTO employee_details VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', '2021-06-10', 2, 70000, TRUE);
INSERT INTO employee_details VALUES (104, 'Bob', 'Wilson', 'b.wilson@company.com', '2018-11-05', 4, 95000, TRUE);
INSERT INTO employee_details VALUES (105, 'Charlie', 'Davis', 'c.davis@company.com', '2022-02-01', 5, 60000, TRUE);
INSERT INTO projects VALUES (10, 'Alpha Development', '2023-01-01', '2023-12-31', 101, 1, 'In Progress');
INSERT INTO projects VALUES (11, 'Beta Marketing', '2023-02-15', '2023-08-30', 103, 2, 'Planning');
INSERT INTO projects VALUES (12, 'Gamma Audit', '2023-03-01', '2023-06-30', 104, 4, 'Completed');
INSERT INTO projects VALUES (13, 'Delta Expansion', '2023-04-10', '2024-04-10', 101, 1, 'In Progress');
INSERT INTO projects VALUES (14, 'Epsilon Support', '2023-05-20', '2023-11-20', 105, 5, 'Active');
INSERT INTO project_tasks VALUES (1001, 10, 'Design Module A', 1, 40, 101, '2023-02-01');
INSERT INTO project_tasks VALUES (1002, 10, 'Code Module A', 1, 120, 102, '2023-05-01');
INSERT INTO project_tasks VALUES (1003, 11, 'Market Research', 2, 80, 103, '2023-04-01');
INSERT INTO project_tasks VALUES (1004, 12, 'Yearly Report', 3, 200, 104, '2023-06-01');
INSERT INTO project_tasks VALUES (1005, 14, 'System Patch', 1, 30, 105, '2023-06-15');
INSERT INTO project_assignments VALUES (5001, 10, 101, 'Lead Architect', 200, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (5002, 10, 102, 'Developer', 400, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (5003, 11, 103, 'Analyst', 150, '2023-02-15', '2023-08-30');
INSERT INTO project_assignments VALUES (5004, 12, 104, 'Auditor', 300, '2023-03-01', '2023-06-30');
INSERT INTO project_assignments VALUES (5005, 14, 105, 'Support Lead', 100, '2023-05-20', '2023-11-20');
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_rate INTEGER;
UPDATE departments SET internal_code = 'D' || dept_id;
UPDATE employee_details SET phone_number = '555-010' || emp_id;
UPDATE projects SET priority_level = 1;
UPDATE project_tasks SET status = 'Pending';
UPDATE project_assignments SET cost_rate = 50;
CREATE TABLE logs (log_id SERIAL PRIMARY KEY, log_message TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO logs (log_message) SELECT 'System initialized with ' || count(*) || ' departments' FROM departments;
INSERT INTO logs (log_message) SELECT 'Employee count: ' || count(*) FROM employee_details;
INSERT INTO logs (log_message) VALUES ('Permissions granted to analyst_user');
INSERT INTO logs (log_message) VALUES ('Permissions granted to manager_role');
CREATE TABLE archive_projects (archive_id SERIAL PRIMARY KEY, original_project_id INTEGER, archive_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO archive_projects (original_project_id) SELECT project_id FROM projects WHERE status = 'Completed';
ALTER TABLE logs ADD COLUMN severity INTEGER;
ALTER TABLE archive_projects ADD COLUMN reason TEXT;
UPDATE logs SET severity = 1;
UPDATE archive_projects SET reason = 'Project Finished';
CREATE TABLE feedback (feedback_id SERIAL PRIMARY KEY, project_id INTEGER REFERENCES projects(project_id), comment TEXT);
INSERT INTO feedback (project_id, comment) VALUES (12, 'Successful audit');
CREATE TABLE audit_trail (audit_id SERIAL PRIMARY KEY, table_name VARCHAR(50), action_type VARCHAR(10), ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_trail (table_name, action_type) VALUES ('projects', 'INSERT');
INSERT INTO audit_trail (table_name, action_type) VALUES ('departments', 'INSERT');
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_title SET NOT NULL;
ALTER TABLE feedback ALTER COLUMN comment SET NOT NULL;
ALTER TABLE audit_trail ALTER COLUMN table_name SET NOT NULL;
ALTER TABLE audit_trail ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE logs ALTER COLUMN log_message SET NOT NULL;
ALTER TABLE archive_projects ALTER COLUMN original_project_id SET NOT NULL;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North' WHERE dept_id IN (1, 2);
UPDATE departments SET region = 'South' WHERE dept_id IN (3, 4, 5);
ALTER TABLE employee_details ADD COLUMN job_title VARCHAR(50);
UPDATE employee_details SET job_title = 'Senior Engineer' WHERE emp_id = 101;
UPDATE employee_details SET job_title = 'Junior Engineer' WHERE emp_id = 102;
UPDATE employee_details SET job_title = 'Manager' WHERE emp_id = 103;
UPDATE employee_details SET job_title = 'Accountant' WHERE emp_id = 104;
UPDATE employee_details SET job_title = 'Support Specialist' WHERE emp_id = 105;
ALTER TABLE projects ADD COLUMN category VARCHAR(30);
UPDATE projects SET category = 'IT' WHERE dept_id = 1;
UPDATE projects SET category = 'Marketing' WHERE dept_id = 2;
UPDATE projects SET category = 'Admin' WHERE dept_id IN (3, 4, 5);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_completed = TRUE WHERE status = 'Completed';
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER DEFAULT 0;
UPDATE project_assignments SET hours_worked = 10;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_dept = 103 WHERE dept_id = 2;
UPDATE departments SET head_of_dept = 104 WHERE dept_id = 4;
ALTER TABLE feedback ADD COLUMN rating INTEGER;
UPDATE feedback SET rating = 5;
ALTER TABLE audit_trail ADD COLUMN user_id INTEGER;
UPDATE audit_trail SET user_id = 101;
ALTER TABLE logs ADD COLUMN source VARCHAR(50);
UPDATE logs SET source = 'SYSTEM_INIT';