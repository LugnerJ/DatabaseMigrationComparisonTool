DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    budget_allocated INT
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW());
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, NOW());
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000);
INSERT INTO projects VALUES (1, 'Cloud Migration', 'Active', '2023-01-01', '2024-01-01', 100000);
INSERT INTO project_milestones VALUES (1, 1, 'Infrastructure Setup', '2023-06-01', FALSE);
INSERT INTO project_tasks VALUES (1, 1, 'Configure VPC', 'Setup virtual network environments', 1, 40);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10) DEFAULT 'US-EAST';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT DEFAULT 100;
ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(1);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20) DEFAULT 'prod';
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 5;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE departments ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN owner_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN category_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN phase_id INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN completion_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags_list TEXT;
ALTER TABLE departments ADD COLUMN support_phone VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INT;
ALTER TABLE task_comments ADD COLUMN user_agent_string TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_cost_basis NUMERIC(10, 2);