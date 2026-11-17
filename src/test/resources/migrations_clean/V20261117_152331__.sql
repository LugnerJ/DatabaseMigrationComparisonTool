DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INT
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON employees TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (9001, 5001, 'Infrastructure Setup', 102, '2023-06-01');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (7001, 9001, 101, 'Initial phase started.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (8001, 5001, 102, 'Lead Developer', 160);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'Finance', 'Building C', 250000.00, 'FIN-001');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 2, '2019-11-05', 75000.00, '555-0101');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority, status, budget_estimate) VALUES (5002, 'Data Audit', '2023-07-01', '2023-09-01', 103, 2, 'Planned', 50000.00);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_level) VALUES (9002, 5002, 'Log analysis', 103, '2023-08-15', 3);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_pinned) VALUES (7002, 9002, 103, 'Audit logs review.', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, skill_required) VALUES (8002, 5002, 103, 'Financial Analyst', 80, 'Excel');
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
UPDATE departments SET department_head_id = 101 WHERE dept_id = 1;
UPDATE employees SET office_floor = 3 WHERE emp_id = 101;
UPDATE projects SET target_market = 'Enterprise' WHERE project_id = 5001;
UPDATE tasks SET tags = 'infrastructure,cloud' WHERE task_id = 9001;
UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 7001;
UPDATE project_assignments SET remote_enabled = TRUE WHERE assignment_id = 8001;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, department_head_id) VALUES (4, 'Operations', 'Building D', 400000.00, 'OPS-001', 102);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_floor) VALUES (104, 'Bob', 'White', 'bob.white@corp.com', 4, '2022-02-10', 88000.00, '555-0102', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority, status, budget_estimate, target_market) VALUES (5003, 'Internal Training', '2023-10-01', '2023-12-01', 104, 3, 'Open', 10000.00, 'Internal');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_level, tags) VALUES (9003, 5003, 'Schedule sessions', 104, '2023-10-15', 1, 'training');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_pinned, reaction_count) VALUES (7003, 9003, 104, 'Session details finalized.', FALSE, 0);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, skill_required, remote_enabled) VALUES (8003, 5003, 104, 'Coordinator', 40, 'Communication', TRUE);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
UPDATE departments SET is_active = TRUE WHERE dept_id = 1;
UPDATE employees SET job_title = 'Software Engineer' WHERE emp_id = 101;
UPDATE projects SET region = 'North America' WHERE project_id = 5001;
UPDATE tasks SET priority_label = 'High' WHERE task_id = 9001;
UPDATE task_comments SET visibility_level = 'internal' WHERE comment_id = 7001;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 8001;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, department_head_id, is_active) VALUES (5, 'Legal', 'Building E', 150000.00, 'LEG-001', 103, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_floor, job_title) VALUES (105, 'Eve', 'Black', 'eve.black@corp.com', 5, '2021-08-12', 95000.00, '555-0105', 2, 'Counsel');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority, status, budget_estimate, target_market, region) VALUES (5004, 'Compliance Review', '2023-11-01', '2024-02-01', 105, 1, 'Planned', 20000.00, 'Regulatory', 'Global');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_level, tags, priority_label) VALUES (9004, 5004, 'Document review', 105, '2023-12-01', 5, 'legal,compliance', 'Critical');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_pinned, reaction_count, visibility_level) VALUES (7004, 9004, 105, 'Starting legal audit.', FALSE, 2, 'private');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, skill_required, remote_enabled, start_date) VALUES (8004, 5004, 105, 'Lead Lawyer', 200, 'Policy Analysis', FALSE, '2023-11-01')