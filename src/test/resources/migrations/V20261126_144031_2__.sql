DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@org.com'), ('dev1', 'dev1@org.com'), ('manager1', 'mgr1@org.com');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'New York'), ('Marketing', 'London'), ('Sales', 'Berlin');
INSERT INTO projects (project_name, dept_id, budget, start_date) VALUES ('Database Migration', 1, 50000.00, '2023-01-01'), ('Brand Refresh', 2, 20000.00, '2023-02-01');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup Schema', 'Define table structures', 1, 2), (1, 'Configure Access', 'Set user permissions', 1, 1);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN profile_data TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency CHAR(3);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES users(user_id);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE users ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE users ADD COLUMN reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INT;
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN impact_score INT;
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(5);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(20);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN retry_count INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE users ADD COLUMN signature_text TEXT;
ALTER TABLE projects ADD COLUMN server_cluster VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN floor_area NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN scaling_factor INT;
ALTER TABLE project_tasks ADD COLUMN bug_report_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_manager VARCHAR(100);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN traffic_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN feature_flags TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255)