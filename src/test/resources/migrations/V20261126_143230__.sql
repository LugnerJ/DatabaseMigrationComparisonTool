DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_heads;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100)
);

CREATE TABLE department_heads (
    head_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    start_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority_level INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    allocated_hours INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('manager_a', 'mgr1@corp.com', 'Manager Alpha');

INSERT INTO departments (dept_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, office_location) VALUES ('HR', 'Building B');

INSERT INTO projects (project_name, budget, dept_id, start_date) VALUES ('Alpha Migration', 50000.00, 1, '2023-01-01');
INSERT INTO projects (project_name, budget, dept_id, start_date) VALUES ('Beta Refactor', 75000.00, 1, '2023-06-01');

INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_user_id) VALUES (1, 'Schema Design', 1, 2);
INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_user_id) VALUES (1, 'Data Import', 2, 2);
INSERT INTO project_tasks (project_id, task_title, priority_level, assigned_user_id) VALUES (2, 'API Cleanup', 1, 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial design phase complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Approved');

INSERT INTO project_assignments (project_id, task_id, user_id, allocated_hours, status_code) VALUES (1, 1, 2, 40, 'IN_PROGRESS');
INSERT INTO project_assignments (project_id, task_id, user_id, allocated_hours, status_code) VALUES (1, 2, 2, 20, 'PENDING');
INSERT INTO project_assignments (project_id, task_id, user_id, allocated_hours, status_code) VALUES (2, 3, 3, 60, 'COMPLETED');

INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('users', 'INSERT', 'system');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'system');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'system');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE department_heads ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE department_heads ADD COLUMN designation VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE department_heads ADD COLUMN department_group VARCHAR(50);
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE department_heads ADD COLUMN is_temporary BOOLEAN;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN reminder_set BOOLEAN;
ALTER TABLE department_heads ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reference_link TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE department_heads ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certifications TEXT;
ALTER TABLE project_assignments ADD COLUMN compliance_check_date DATE;
ALTER TABLE department_heads ADD COLUMN access_token VARCHAR(255);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(3);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE audit_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity INTEGER;
ALTER TABLE department_heads ADD COLUMN performance_rating NUMERIC(3,2)