DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'PLANNING',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000, 'US-01');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Design', 200000, 'US-02');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 80000, 'UI Designer');
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (500, 'Cloud Migration', '2023-01-01', 'ACTIVE');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (1001, 500, 'Setup AWS environment', 101, 40);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Starting the infrastructure setup', 101);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned) VALUES (1, 101, 500, 'Lead');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'JUNIOR';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100) DEFAULT 'INTERNAL';
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;

UPDATE employees SET seniority_level = 'SENIOR' WHERE salary > 90000;
UPDATE projects SET client_name = 'Enterprise X' WHERE project_name = 'Cloud Migration';
UPDATE tasks SET severity_level = 1 WHERE task_id = 1001;
UPDATE departments SET internal_code = 'ENG-001' WHERE department_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
UPDATE task_comments SET is_resolved = TRUE WHERE comment_id = 9001;

INSERT INTO departments (department_id, department_name, budget, location_code, internal_code) VALUES (3, 'Human Resources', 100000, 'US-03', 'HR-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title, seniority_level) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 60000, 'HR Assistant', 'MID');
INSERT INTO projects (project_id, project_name, start_date, status, client_name) VALUES (501, 'Onboarding Portal', '2023-06-01', 'PLANNING', 'HR Internal');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, estimated_hours, severity_level) VALUES (1002, 501, 'Design UI for onboarding', 102, 20, 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, is_resolved) VALUES (9002, 1002, 'Wireframes are ready', 102, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, is_primary) VALUES (2, 102, 501, 'Support', TRUE);

ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50) DEFAULT 'SYSTEM';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE task_comments ADD COLUMN tags TEXT;

UPDATE tasks SET created_by_user = 'Admin' WHERE task_id > 1000;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 500;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 2;
UPDATE task_comments SET tags = 'ui, design' WHERE comment_id = 9002;

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, estimated_hours, severity_level, created_by_user) VALUES (1003, 500, 'Database Schema review', 101, 15, 1, 'Admin');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, is_resolved, tags) VALUES (9003, 1003, 'Needs further review', 101, FALSE, 'sql, schema');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;

UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE employee_id = 101;
UPDATE projects SET completion_percentage = 25 WHERE project_id = 500;
UPDATE departments SET office_floor = 2 WHERE department_id = 1;
UPDATE tasks SET milestone_name = 'Phase 1' WHERE task_id = 1001;
UPDATE project_assignments SET notes = 'Primary lead for migration' WHERE assignment_id = 1;
UPDATE task_comments SET importance_score = 5 WHERE comment_id = 9003;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'UPDATE');
INSERT INTO audit_log (table_name, action_type) VALUES ('tasks', 'INSERT');
INSERT INTO audit_log (table_name, action_type) VALUES ('departments', 'INSERT');
INSERT INTO audit_log (table_name, action_type) VALUES ('tasks', 'DELETE');
INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'UPDATE');

ALTER TABLE audit_log ADD COLUMN user_responsible VARCHAR(50);
UPDATE audit_log SET user_responsible = 'admin_user';

GRANT SELECT ON audit_log TO project_manager;

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'ACTIVE';
SELECT * FROM tasks WHERE severity_level <= 2;

DROP TABLE audit_log;

CREATE TABLE archive_table (
    archive_id INTEGER PRIMARY KEY,
    original_id INTEGER,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO archive_table (archive_id, original_id) VALUES (1, 1001);
INSERT INTO archive_table (archive_id, original_id) VALUES (2, 1002);
INSERT INTO archive_table (archive_id, original_id) VALUES (3, 500);
INSERT INTO archive_table (archive_id, original_id) VALUES (4, 501);
INSERT INTO archive_table (archive_id, original_id) VALUES (5, 101);
INSERT INTO archive_table (archive_id, original_id) VALUES (6, 102);
INSERT INTO archive_table (archive_id, original_id) VALUES (7, 103);
INSERT INTO archive_table (archive_id, original_id) VALUES (8, 9001);
INSERT INTO archive_table (archive_id, original_id) VALUES (9, 9002);
INSERT INTO archive_table (archive_id, original_id) VALUES (10, 9003);