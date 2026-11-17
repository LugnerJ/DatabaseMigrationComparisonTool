DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_only_user;
DROP ROLE IF EXISTS app_admin_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    office_location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_level INTEGER DEFAULT 1,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, budget_code, office_location) VALUES ('Engineering', 'ENG-001', 'Floor 1');
INSERT INTO departments (name, budget_code, office_location) VALUES ('Marketing', 'MKT-001', 'Floor 2');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) 
VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2023-01-01', 'Lead Engineer');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) 
VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2023-02-01', 'Junior Developer');

INSERT INTO projects (name, description, manager_id, status, priority_level, budget_total) 
VALUES ('Migration Alpha', 'System database migration', 1, 'In-Progress', 1, 50000.00);

INSERT INTO tasks (project_id, assignee_id, title, estimated_hours, complexity_score) 
VALUES (1, 2, 'Setup schemas', 10.5, 5);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 1, 'Initial setup looking good');

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 1, 'Technical Lead');

INSERT INTO project_assignments (project_id, employee_id, role_description) 
VALUES (1, 2, 'Developer');

ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE employees IS 'Stores company staff details';
COMMENT ON TABLE tasks IS 'Tracks individual task progress';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) 
VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2023-03-01', 'Analyst');

INSERT INTO tasks (project_id, assignee_id, title, estimated_hours, complexity_score, review_status) 
VALUES (1, 2, 'Final testing', 20.0, 8, 'Pending');

UPDATE employees SET performance_rating = 4.5 WHERE id = 1;
UPDATE projects SET category = 'Infrastructure' WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned) 
VALUES (1, 1, 'Critical task, please prioritize', TRUE);

ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;

UPDATE departments SET region = 'North America' WHERE id = 1;
UPDATE departments SET region = 'Europe' WHERE id = 2;
UPDATE tasks SET archived = FALSE WHERE id = 1;
UPDATE projects SET version_tag = 'v1.0.0' WHERE id = 1;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) 
VALUES (1, 'Diana', 'Prince', 'diana@example.com', '2023-04-01', 'Systems Architect');

INSERT INTO projects (name, description, manager_id, status, priority_level, budget_total, category, version_tag) 
VALUES ('Cloud Transformation', 'Move to cloud', 3, 'Planned', 2, 100000.00, 'Infrastructure', 'v0.1.0');

INSERT INTO tasks (project_id, assignee_id, title, estimated_hours, complexity_score, review_status, archived) 
VALUES (2, 3, 'Audit existing servers', 40.0, 9, 'Not Started', FALSE);

UPDATE task_comments SET visibility_level = 2 WHERE id = 1;
UPDATE employees SET remote_work_status = TRUE WHERE id = 3;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE departments SET cost_center_id = 'CC-100' WHERE id = 1;
UPDATE projects SET stakeholder_email = 'stakeholder@example.com' WHERE id = 1;
UPDATE employees SET emergency_contact = 'Emergency Contact 1' WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (2, 3, 'Starting infrastructure audit', FALSE, 1);

INSERT INTO project_assignments (project_id, employee_id, role_description, end_date) 
VALUES (2, 3, 'Lead Architect', '2024-12-31');

UPDATE tasks SET parent_task_id = 1 WHERE id = 2;

ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage NUMERIC(5, 2);

UPDATE tasks SET last_modified_by = 'SystemUser' WHERE id = 1;
UPDATE departments SET floor_number = 1 WHERE id = 1;
UPDATE projects SET launch_date = '2024-06-01' WHERE id = 1;
UPDATE project_assignments SET utilization_percentage = 100.00 WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (2, 3, 'Completed initial server list', TRUE, 2);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, remote_work_status) 
VALUES (2, 'Eve', 'White', 'eve@example.com', '2023-05-01', 'Manager', FALSE);

UPDATE projects SET manager_id = 4 WHERE id = 2;

ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);

UPDATE projects SET is_public = TRUE WHERE id = 1;
UPDATE tasks SET resolution_code = 'SUCCESS' WHERE id = 1;
UPDATE departments SET building_id = 'B-10' WHERE id = 1;
UPDATE project_assignments SET approval_status = 'Approved' WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (2, 4, 'Approved, please proceed', FALSE, 2);

INSERT INTO projects (name, description, manager_id, status, priority_level, budget_total, category, version_tag, is_public) 
VALUES ('Data Warehouse', 'Building data warehouse', 4, 'Draft', 3, 200000.00, 'Data', 'v0.0.1', FALSE);

UPDATE tasks SET archived = TRUE WHERE id = 2;

ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_access_level VARCHAR(20);

UPDATE employees SET contract_type = 'Full-Time' WHERE id = 1;
UPDATE tasks SET priority_label = 'High' WHERE id = 1;
UPDATE departments SET head_of_department_email = 'hod@example.com' WHERE id = 1;
UPDATE project_assignments SET project_access_level = 'Read-Write' WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (1, 2, 'Work finalized', FALSE, 1);

INSERT INTO projects (name, description, manager_id, status, priority_level, budget_total, category, version_tag, is_public) 
VALUES ('App Update', 'Feature update', 1, 'In-Progress', 2, 75000.00, 'Software', 'v2.0.0', TRUE);

UPDATE tasks SET archived = FALSE WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (3, 1, 'Deployment initiated', TRUE, 2);

ALTER TABLE employees ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);

UPDATE departments SET department_head_id = 1 WHERE id = 1;
UPDATE projects SET compliance_standard = 'ISO-27001' WHERE id = 1;
UPDATE tasks SET tags = 'Critical,Core' WHERE id = 1;
UPDATE project_assignments SET assignment_type = 'Primary' WHERE id = 1;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, remote_work_status, contract_type) 
VALUES (1, 'Frank', 'Castle', 'frank@example.com', '2023-06-01', 'QA', TRUE, 'Contractor');

INSERT INTO tasks (project_id, assignee_id, title, estimated_hours, complexity_score, review_status, archived, priority_label) 
VALUES (3, 5, 'QA Regression', 15.0, 6, 'Pending', FALSE, 'Medium');

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (4, 5, 'Regression tests running', FALSE, 1);

UPDATE projects SET status = 'Completed' WHERE id = 1;

ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;

UPDATE departments SET created_by = 'SystemAdmin' WHERE id = 1;
UPDATE projects SET created_at = CURRENT_TIMESTAMP WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned, visibility_level) 
VALUES (4, 5, 'Tests passed successfully', TRUE, 2);

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM departments;
SELECT * FROM project_assignments;
SELECT * FROM task_comments;