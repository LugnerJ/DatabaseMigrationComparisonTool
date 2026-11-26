DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location_code TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_allocation NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    active_status BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    profile_summary TEXT
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    office_room_number TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status_flag TEXT,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role TEXT,
    hourly_rate_factor NUMERIC(5, 2)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (2, 'HR', 'LA', 200000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (3, 'Marketing', 'SF', 350000.00);

INSERT INTO users (user_id, username, email, role_level) VALUES (1, 'admin_user', 'admin@example.com', 10);
INSERT INTO users (user_id, username, email, role_level) VALUES (2, 'dev_user', 'dev@example.com', 5);
INSERT INTO users (user_id, username, email, role_level) VALUES (3, 'mkt_user', 'mkt@example.com', 3);

INSERT INTO projects (project_id, project_code, project_name, status_flag) VALUES (101, 'PRJ-001', 'Cloud Migration', 'IN-PROGRESS');
INSERT INTO projects (project_id, project_code, project_name, status_flag) VALUES (102, 'PRJ-002', 'Data Analytics', 'PLANNED');

INSERT INTO tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (1, 101, 2, 'Setup database cluster', 50);
INSERT INTO tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (2, 101, 2, 'Load initial data', 20);

INSERT INTO task_comments (comment_id, task_id, author_user_id, comment_text) VALUES (1, 1, 1, 'Ensure indices are optimized');
INSERT INTO task_comments (comment_id, task_id, author_user_id, comment_text) VALUES (2, 1, 2, 'Indices created as requested');

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address_line_1 TEXT;
ALTER TABLE users ADD COLUMN address_line_2 TEXT;
ALTER TABLE users ADD COLUMN city TEXT;
ALTER TABLE users ADD COLUMN state_code TEXT;
ALTER TABLE users ADD COLUMN postal_code TEXT;
ALTER TABLE users ADD COLUMN country TEXT;
ALTER TABLE tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head_name TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_code TEXT;
ALTER TABLE departments ADD COLUMN physical_floor INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employee_details ADD COLUMN job_title TEXT;
ALTER TABLE employee_details ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_details ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;
ALTER TABLE project_assignments ADD COLUMN billable_hours_monthly INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN ip_address_origin TEXT;
ALTER TABLE task_comments ADD COLUMN device_agent_info TEXT;