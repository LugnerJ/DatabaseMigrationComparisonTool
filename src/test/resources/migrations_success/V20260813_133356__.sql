DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    project_lead INTEGER REFERENCES employees(emp_id),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level VARCHAR(20),
    task_notes TEXT
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, 'Bob');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 'Junior Dev');
INSERT INTO projects (project_id, project_name, status, project_lead) VALUES (501, 'Migration Alpha', 'In Progress', 101);
INSERT INTO tasks (task_id, project_id, task_title, assigned_to) VALUES (1001, 501, 'Database Schema Setup', 101);
INSERT INTO task_comments (comment_id, task_id, comment_body, commented_by) VALUES (5001, 1001, 'Base tables created', 101);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN has_kitchenette BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
UPDATE employees SET salary = 95000.00 WHERE emp_id = 101;
UPDATE projects SET budget_allocated = 750000.00 WHERE project_id = 501;
UPDATE tasks SET difficulty_level = 'High' WHERE task_id = 1001;
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, 'Charlie');
INSERT INTO employees VALUES (103, 'Eve', 'Brown', 'eve.brown@corp.com', CURRENT_DATE, 60000.00, 3, 'Recruiter', TRUE, '555-0101', NULL, NULL, 5, NULL, NULL);
CREATE TABLE system_logs (log_id SERIAL PRIMARY KEY, event_desc TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
INSERT INTO system_logs (event_desc) VALUES ('Initial schema setup complete');
INSERT INTO system_logs (event_desc) VALUES ('Permissions assigned');
INSERT INTO system_logs (event_desc) VALUES ('Employee 101 added');
INSERT INTO system_logs (event_desc) VALUES ('Employee 102 added');
INSERT INTO system_logs (event_desc) VALUES ('Employee 103 added');
INSERT INTO system_logs (event_desc) VALUES ('Project 501 added');
INSERT INTO system_logs (event_desc) VALUES ('Task 1001 added');
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(512);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);