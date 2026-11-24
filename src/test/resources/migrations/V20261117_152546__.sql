DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_worker;
DROP USER IF EXISTS analyst_user;
CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    rank_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER,
    payload TEXT
);
INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO users_profiles (user_id, username, email, dept_id, rank_level) VALUES (101, 'admin_user', 'admin@corp.com', 1, 10);
INSERT INTO users_profiles (user_id, username, email, dept_id, rank_level) VALUES (102, 'dev_lead', 'lead@corp.com', 1, 8);
INSERT INTO projects (project_id, title, status, manager_id) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 101);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 102, 'Setup AWS environment', 1);
INSERT INTO system_logs (event_name, user_id, payload) VALUES ('INITIALIZATION', 101, 'Database schema initialized successfully');
GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT, INSERT ON system_logs TO service_worker;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10,2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
COMMENT ON TABLE users_profiles IS 'Stores user account details and hierarchy';
COMMENT ON COLUMN users_profiles.rank_level IS 'Rank from 1 to 10';
COMMENT ON TABLE projects IS 'Tracks corporate project timelines';
CREATE INDEX idx_user_dept ON users_profiles(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_logs_timestamp ON system_logs(event_timestamp);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_user_username ON users_profiles(username);
CREATE INDEX idx_project_title ON projects(title);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_logs_severity ON system_logs(severity_level);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_dept_budget ON departments(budget);
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_logs_user ON system_logs(user_id);
CREATE INDEX idx_task_completion ON project_tasks(is_completed);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_project_end ON projects(end_date);
CREATE INDEX idx_user_active ON users_profiles(is_active);
CREATE INDEX idx_user_rank ON users_profiles(rank_level);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_logs_event ON system_logs(event_name);
CREATE INDEX idx_member_role ON project_members(role);
CREATE INDEX idx_member_joined ON project_members(joined_at);
CREATE INDEX idx_user_last_login ON users_profiles(last_login);
CREATE INDEX idx_project_complexity ON projects(complexity_score);
CREATE INDEX idx_task_estimate ON project_tasks(estimated_hours);
CREATE INDEX idx_task_actual ON project_tasks(actual_hours);
CREATE INDEX idx_dept_location ON departments(office_location);
CREATE INDEX idx_dept_contact ON departments(contact_email);
CREATE INDEX idx_logs_ip ON system_logs(ip_address);
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(10,2);
ALTER TABLE users_profiles ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate DECIMAL(15,2);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN certification_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN client_version VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE projects ADD COLUMN github_url VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN session_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE project_members ADD COLUMN manager_override BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate DECIMAL(10,2)