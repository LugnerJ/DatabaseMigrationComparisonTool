DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_on TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NY-01', 5000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Human Resources', 'NY-02', 1500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (3, 'Marketing', 'CA-01', 2000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 82000, 1, 'Junior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-06-10', 70000, 2, 'HR Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 101, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (502, 'Website Overhaul', '2023-06-01', '2023-12-31', 102, 'Planned', 2);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1001, 501, 'Setup DB Cluster', 101, '2023-02-01', 40, 35);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1002, 501, 'Configure Networking', 102, '2023-02-15', 20, 25);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1003, 502, 'Design Mockups', 102, '2023-07-01', 15, 10);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by, created_on) VALUES (9001, 1001, 'Initial setup completed successfully.', 101, '2023-01-20 10:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by, created_on) VALUES (9002, 1001, 'Waiting for security clearance.', 101, '2023-01-21 11:30:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by, created_on) VALUES (9003, 1002, 'Network subnet config pending.', 102, '2023-02-05 09:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (2001, 501, 101, 'Lead', 500);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (2002, 501, 102, 'Contributor', 250);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (2003, 502, 102, 'Lead', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Ray' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Jo' WHERE employee_id = 103;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 501;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 502;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 1002;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 1003;
UPDATE departments SET internal_code = 'ENG-01', division_name = 'Tech' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01', division_name = 'Admin' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT-01', division_name = 'Growth' WHERE department_id = 3;
UPDATE employees SET remote_work_eligibility = TRUE WHERE employee_id = 101;
UPDATE projects SET project_type = 'Infrastructure' WHERE project_id = 501;
UPDATE projects SET project_type = 'Web' WHERE project_id = 502;
UPDATE tasks SET is_flagged = TRUE WHERE actual_hours > estimated_hours;
UPDATE task_comments SET visibility_level = 2 WHERE created_by = 101;
UPDATE project_assignments SET start_assignment = '2023-01-01', end_assignment = '2024-01-01' WHERE assignment_id = 2001;
UPDATE project_assignments SET start_assignment = '2023-01-01', end_assignment = '2023-06-01' WHERE assignment_id = 2002;
UPDATE project_assignments SET start_assignment = '2023-06-01', end_assignment = '2023-12-31' WHERE assignment_id = 2003;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_on SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN task_description SET DEFAULT 'No description provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location_code SET DEFAULT 'HQ';
ALTER TABLE task_comments ALTER COLUMN visibility_level SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'General';
ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN client_reference TO external_id;
ALTER TABLE departments RENAME COLUMN division_name TO unit_name;
ALTER TABLE tasks RENAME COLUMN severity_level TO urgency;
ALTER TABLE task_comments RENAME COLUMN visibility_level TO access_level;
ALTER TABLE project_assignments RENAME COLUMN role_name TO position_title;
ALTER TABLE employees DROP COLUMN social_security_number;
ALTER TABLE employees DROP COLUMN emergency_contact;
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE projects DROP COLUMN budget_estimate;
ALTER TABLE projects DROP COLUMN project_type;
ALTER TABLE projects DROP COLUMN external_id;
ALTER TABLE tasks DROP COLUMN is_flagged;
ALTER TABLE tasks DROP COLUMN urgency;
ALTER TABLE task_comments DROP COLUMN access_level;
ALTER TABLE project_assignments DROP COLUMN start_assignment;
ALTER TABLE project_assignments DROP COLUMN end_assignment;
ALTER TABLE project_assignments DROP COLUMN position_title;
ALTER TABLE employees DROP COLUMN middle_initial;
ALTER TABLE employees DROP COLUMN remote_work_eligibility;
ALTER TABLE departments DROP COLUMN unit_name;