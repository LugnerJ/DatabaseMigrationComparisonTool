DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    manager_id INTEGER REFERENCES organization_users(user_id),
    budget NUMERIC(15, 2)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES organization_users(user_id),
    role_title VARCHAR(100),
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES organization_users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES organization_users(user_id),
    assignment_role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES organization_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by INTEGER REFERENCES organization_users(user_id),
    log_entry TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES organization_users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
INSERT INTO organization_users (username, email) VALUES ('admin_user', 'admin@org.com');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO projects (project_name) VALUES ('Alpha Migration');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE organization_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE organization_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE organization_users ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE department_staff ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(50);
ALTER TABLE organization_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN creation_reason TEXT;
ALTER TABLE department_staff ADD COLUMN contract_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE organization_users ADD COLUMN account_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN global_region VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_logged_date DATE;
ALTER TABLE organization_users ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE department_staff ADD COLUMN manager_id INTEGER REFERENCES organization_users(user_id);
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN archived_status BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN raw_request_data TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;