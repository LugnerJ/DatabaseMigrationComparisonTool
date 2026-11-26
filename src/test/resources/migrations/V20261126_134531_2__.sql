DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_records;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(500) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    hire_date DATE,
    employee_level INTEGER,
    profile_metadata TEXT
);
CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_manager_id INTEGER REFERENCES user_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE task_records (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_title VARCHAR(500),
    priority_level INTEGER,
    estimated_hours NUMERIC(10, 2),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES task_records(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    hours_allocated NUMERIC(10, 2)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(50)
);
INSERT INTO company_departments (dept_id, dept_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO company_departments (dept_id, dept_name, budget_allocation) VALUES (2, 'Operations', 300000.00);
INSERT INTO company_departments (dept_id, dept_name, budget_allocation) VALUES (3, 'Marketing', 200000.00);
INSERT INTO user_profiles (user_id, full_name, email, dept_id) VALUES (101, 'Alice Smith', 'alice@company.com', 1);
INSERT INTO user_profiles (user_id, full_name, email, dept_id) VALUES (102, 'Bob Jones', 'bob@company.com', 1);
INSERT INTO project_details (project_id, project_name, project_manager_id) VALUES (5001, 'Infrastructure Upgrade', 101);
INSERT INTO project_details (project_id, project_name, project_manager_id) VALUES (5002, 'Cloud Migration', 102);
INSERT INTO task_records (task_id, project_id, task_title, priority_level) VALUES (9001, 5001, 'Setup Load Balancers', 1);
INSERT INTO task_records (task_id, project_id, task_title, priority_level) VALUES (9002, 5002, 'Data Migration', 2);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (1, 9001, 101, 'Started phase 1');
GRANT SELECT ON company_departments TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON project_details TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_records TO service_app_user;
GRANT SELECT, INSERT ON task_comments TO service_app_user;
GRANT SELECT, INSERT ON system_logs TO service_app_user;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_details ADD COLUMN priority_label VARCHAR(50) DEFAULT 'NORMAL';
ALTER TABLE project_details ADD COLUMN confidential_data TEXT;
ALTER TABLE task_records ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE task_records ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10) DEFAULT 'US';
ALTER TABLE company_departments ADD COLUMN manager_contact_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);