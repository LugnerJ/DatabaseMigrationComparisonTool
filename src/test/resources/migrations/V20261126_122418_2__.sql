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
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    total_cost NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, TRUE, 'Lead Engineer');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 78000.00, TRUE, 'Developer');
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.b@corp.com', '2019-11-05', 65000.00, TRUE, 'Marketing Specialist');
INSERT INTO projects VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 150000.00);
INSERT INTO projects VALUES (2, 2, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Planned', 2, 50000.00);
INSERT INTO tasks VALUES (1001, 1, 101, 'Setup production cluster', '2023-02-01', FALSE, 40);
INSERT INTO tasks VALUES (1002, 1, 102, 'API documentation', '2023-02-15', TRUE, 20);
INSERT INTO tasks VALUES (1003, 2, 103, 'Social media assets', '2023-07-01', FALSE, 30);
INSERT INTO task_comments VALUES (5001, 1001, 101, 'Initial configuration done.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1002, 102, 'Documentation reviewed.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9001, 1, 101, 'Team Lead', 100);
INSERT INTO project_assignments VALUES (9002, 1, 102, 'Contributor', 80);
INSERT INTO project_assignments VALUES (9003, 2, 103, 'Project Coordinator', 100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active, job_title) VALUES (104, 3, 'Robert', 'Wilson', 'robert.w@corp.com', '2022-01-10', 60000.00, TRUE, 'HR Manager');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority, total_cost) VALUES (3, 3, 'Internal Training', '2023-08-01', '2023-12-01', 'In Progress', 3, 20000.00);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, is_completed, estimated_hours) VALUES (1004, 3, 104, 'Create curriculum', '2023-09-01', FALSE, 15);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (9004, 3, 104, 'Manager', 50);
INSERT INTO task_comments (comment_id, task_id, emp_id, comment_text, created_at) VALUES (5003, 1004, 104, 'Training material draft ready', CURRENT_TIMESTAMP);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1001;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'IT Support', 'Building D', 75000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active, job_title) VALUES (105, 4, 'Sarah', 'Miller', 's.miller@corp.com', '2023-01-05', 55000.00, TRUE, 'Support Tech');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority, total_cost) VALUES (4, 4, 'Hardware Refresh', '2023-09-01', '2024-03-01', 'Planned', 2, 100000.00);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, is_completed, estimated_hours) VALUES (1005, 4, 105, 'Replace monitors', '2023-10-01', FALSE, 10);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (9005, 4, 105, 'Technician', 100);
INSERT INTO task_comments (comment_id, task_id, emp_id, comment_text, created_at) VALUES (5004, 1005, 105, 'Inventory check in progress', CURRENT_TIMESTAMP);
UPDATE departments SET budget = 600000.00 WHERE dept_id = 1;
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 102;
UPDATE projects SET total_cost = 175000.00 WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 45 WHERE task_id = 1001;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE employees RENAME COLUMN job_title TO role_title;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN task_description TO description;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_description TO assignment_role;
INSERT INTO departments (dept_id, department_name, location, budget) VALUES (5, 'Legal', 'Building A', 200000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active, role_title) VALUES (106, 5, 'Kevin', 'Davis', 'k.davis@corp.com', '2022-05-15', 95000.00, TRUE, 'Counsel');
INSERT INTO projects (project_id, dept_id, title, start_date, end_date, status, priority, total_cost) VALUES (5, 5, 'Compliance Audit', '2023-10-01', '2024-01-01', 'Planned', 1, 30000.00);
INSERT INTO tasks (task_id, project_id, assigned_to, description, due_date, is_completed, estimated_hours) VALUES (1006, 5, 106, 'Draft audit report', '2023-11-01', FALSE, 25);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assignment_role, allocation_percentage) VALUES (9006, 5, 106, 'Lead', 100);
INSERT INTO task_comments (comment_id, task_id, emp_id, body, created_at) VALUES (5005, 1006, 106, 'Initial findings ready', CURRENT_TIMESTAMP);
UPDATE employees SET salary = salary * 1.02 WHERE dept_id = 5;
UPDATE projects SET status = 'In Progress' WHERE project_id = 5;
UPDATE tasks SET is_completed = FALSE WHERE task_id = 1006;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 5005;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 100;
INSERT INTO departments (dept_id, department_name, location, budget) VALUES (6, 'R&D', 'Building E', 1000000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active, role_title) VALUES (107, 6, 'Diana', 'Prince', 'd.prince@corp.com', '2023-02-20', 110000.00, TRUE, 'Research Scientist');
INSERT INTO projects (project_id, dept_id, title, start_date, end_date, status, priority, total_cost) VALUES (6, 6, 'Prototyping', '2023-11-01', '2024-05-01', 'Planned', 1, 500000.00);
INSERT INTO tasks (task_id, project_id, assigned_to, description, due_date, is_completed, estimated_hours) VALUES (1007, 6, 107, 'Lab experiments', '2024-01-01', FALSE, 200);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assignment_role, allocation_percentage) VALUES (9007, 6, 107, 'Scientist', 100);
INSERT INTO task_comments (comment_id, task_id, emp_id, body, created_at) VALUES (5006, 1007, 107, 'Material requisition submitted', CURRENT_TIMESTAMP);
UPDATE employees SET salary = salary * 1.10 WHERE emp_id = 107;
UPDATE projects SET priority = 1 WHERE project_id = 6;
UPDATE tasks SET estimated_hours = 250 WHERE task_id = 1007;
UPDATE task_comments SET body = 'Updated requisition details' WHERE comment_id = 5006;
ALTER TABLE tasks ALTER COLUMN description SET DEFAULT 'No description';
ALTER TABLE projects ALTER COLUMN title SET DEFAULT 'Untitled Project';
ALTER TABLE employees ALTER COLUMN role_title SET DEFAULT 'Staff';
ALTER TABLE departments ALTER COLUMN department_name SET DEFAULT 'General';
ALTER TABLE project_assignments ALTER COLUMN assignment_role SET DEFAULT 'General';
ALTER TABLE task_comments ALTER COLUMN body SET DEFAULT 'Empty comment';
COMMIT;