DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    total_estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_duration INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    assignment_role VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 88000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2, 75000, TRUE);

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 2000);
INSERT INTO projects VALUES (5002, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Completed', 500);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_duration, assigned_to) VALUES (5001, 'Setup Load Balancer', 1, 40, 101);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_duration, assigned_to) VALUES (5001, 'Database Sharding', 2, 80, 102);

INSERT INTO team_members (emp_id, role_title, assigned_date) VALUES (101, 'Senior Dev', '2023-01-05');
INSERT INTO team_members (emp_id, role_title, assigned_date) VALUES (102, 'DevOps', '2023-01-05');

INSERT INTO project_assignments (project_id, member_id, assignment_role, is_lead) VALUES (5001, 1, 'Architecture', TRUE);
INSERT INTO project_assignments (project_id, member_id, assignment_role, is_lead) VALUES (5001, 2, 'Implementation', FALSE);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial configuration started', 101);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for hardware specs', 102);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE team_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(4,2);

UPDATE projects SET priority_level = 1, budget_approved = TRUE WHERE project_id = 5001;
UPDATE projects SET priority_level = 3, budget_approved = TRUE WHERE project_id = 5002;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;

UPDATE departments SET department_head = 'Jane Doe' WHERE dept_id = 1;
UPDATE departments SET department_head = 'John Smith' WHERE dept_id = 2;

UPDATE team_members SET availability_percent = 100 WHERE member_id = 1;
UPDATE team_members SET availability_percent = 80 WHERE member_id = 2;

UPDATE task_comments SET sentiment_score = 0.95 WHERE comment_id = 1;
UPDATE task_comments SET sentiment_score = 0.50 WHERE comment_id = 2;

UPDATE project_assignments SET workload_factor = 1.5 WHERE assignment_id = 1;
UPDATE project_assignments SET workload_factor = 1.0 WHERE assignment_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('projects', 'UPDATE', 'project_manager');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('task_comments', 'INSERT', 'project_manager');