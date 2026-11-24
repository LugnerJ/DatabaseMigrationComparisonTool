DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    location_code INT DEFAULT 0
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    dept_id INT REFERENCES departments(id),
    rank INT DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INT DEFAULT 5,
    budget_limit NUMERIC(15, 2),
    manager_id INT REFERENCES users_auth(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_auth(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assignee_id INT REFERENCES users_auth(id),
    summary VARCHAR(1000),
    status VARCHAR(50) DEFAULT 'OPEN',
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    review_required BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_auth ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;

INSERT INTO departments (name, budget, internal_code) VALUES ('Engineering', 500000.00, 'ENG-01');
INSERT INTO departments (name, budget, internal_code) VALUES ('Marketing', 200000.00, 'MKT-01');
INSERT INTO users_auth (username, email, dept_id) VALUES ('manager_bob', 'bob@company.com', 1);
INSERT INTO users_auth (username, email, dept_id) VALUES ('dev_alice', 'alice@company.com', 1);
INSERT INTO projects (title, manager_id, project_type) VALUES ('Cloud Migration', 1, 'INFRA');
INSERT INTO project_tasks (project_id, assignee_id, summary, complexity_score) VALUES (1, 2, 'Setup AWS VPC', 8);

UPDATE users_auth SET rank = 10 WHERE username = 'manager_bob';
UPDATE projects SET progress_percentage = 15 WHERE title = 'Cloud Migration';
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE task_id = 1;

CREATE INDEX idx_user_dept ON users_auth(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, internal_code) VALUES ('Sales', 150000.00, 'SAL-01');
INSERT INTO projects (title, manager_id, project_type) VALUES ('Q4 Sales Drive', 1, 'SALES');

UPDATE departments SET budget = 600000.00 WHERE internal_code = 'ENG-01';
UPDATE users_auth SET is_admin = TRUE WHERE username = 'manager_bob';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

ALTER TABLE users_auth ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INT;

INSERT INTO project_tasks (project_id, assignee_id, summary, complexity_score) VALUES (2, 2, 'Prepare pitch deck', 3);

UPDATE project_tasks SET status = 'COMPLETED', actual_hours = 5 WHERE task_id = 1;
UPDATE projects SET progress_percentage = 100 WHERE title = 'Cloud Migration';

ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, budget, internal_code) VALUES ('HR', 100000.00, 'HR-01');

ALTER TABLE users_auth ADD COLUMN employment_start_date DATE;
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(100);

UPDATE users_auth SET job_title = 'Senior Manager' WHERE username = 'manager_bob';
UPDATE users_auth SET job_title = 'Junior Developer' WHERE username = 'dev_alice';

GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN invoice_reference VARCHAR(50);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Support');

UPDATE projects SET budget_limit = 1000000.00 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_limit = 50000.00 WHERE title = 'Q4 Sales Drive';

ALTER TABLE departments ADD COLUMN max_employees INT DEFAULT 50;
ALTER TABLE departments ADD COLUMN min_employees INT DEFAULT 1;

UPDATE departments SET max_employees = 100 WHERE internal_code = 'ENG-01';

ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);

INSERT INTO project_tasks (project_id, assignee_id, summary, complexity_score) VALUES (2, 1, 'Review Leads', 2);

UPDATE project_tasks SET status = 'PENDING' WHERE task_id = 2;
UPDATE project_tasks SET status = 'PENDING' WHERE task_id = 3;

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;

UPDATE projects SET is_archived = FALSE WHERE title = 'Cloud Migration';
UPDATE projects SET is_archived = FALSE WHERE title = 'Q4 Sales Drive';

ALTER TABLE users_auth ADD COLUMN preferences_json TEXT;
ALTER TABLE users_auth ADD COLUMN recovery_email VARCHAR(255);

UPDATE users_auth SET recovery_email = 'backup@company.com' WHERE username = 'manager_bob';
UPDATE users_auth SET recovery_email = 'backup_alice@company.com' WHERE username = 'dev_alice';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

ALTER TABLE departments ADD COLUMN region_id INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';

UPDATE departments SET timezone = 'EST' WHERE internal_code = 'ENG-01';
UPDATE departments SET timezone = 'PST' WHERE internal_code = 'SAL-01';

ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_high_priority = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_high_priority = FALSE WHERE task_id = 2;

ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_channel VARCHAR(100);

UPDATE projects SET target_market = 'Global' WHERE title = 'Cloud Migration';
UPDATE projects SET target_market = 'Domestic' WHERE title = 'Q4 Sales Drive';

ALTER TABLE users_auth ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN lockout_time TIMESTAMP;

UPDATE users_auth SET login_attempts = 0 WHERE username = 'manager_bob';
UPDATE users_auth SET login_attempts = 0 WHERE username = 'dev_alice';

ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE project_tasks ADD COLUMN actual_days INT;

UPDATE project_tasks SET effort_estimate_days = 2 WHERE task_id = 1;
UPDATE project_tasks SET effort_estimate_days = 5 WHERE task_id = 2;

ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;

UPDATE project_tasks SET category_tag = 'DEV' WHERE task_id = 1;
UPDATE project_tasks SET category_tag = 'ADMIN' WHERE task_id = 2;

ALTER TABLE projects ADD COLUMN business_unit_id INT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);

UPDATE projects SET business_unit_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET business_unit_id = 2 WHERE title = 'Q4 Sales Drive';

ALTER TABLE departments ADD COLUMN active_since DATE;
ALTER TABLE departments ADD COLUMN head_office_location VARCHAR(100);

UPDATE departments SET active_since = '2020-01-01' WHERE internal_code = 'ENG-01';
UPDATE departments SET active_since = '2021-05-15' WHERE internal_code = 'SAL-01';

ALTER TABLE users_auth ADD COLUMN access_level VARCHAR(20) DEFAULT 'USER';
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);

UPDATE users_auth SET access_level = 'SUPER' WHERE username = 'manager_bob';
UPDATE users_auth SET access_level = 'USER' WHERE username = 'dev_alice';

ALTER TABLE project_tasks ADD COLUMN resolution_code INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN feedback_score INT DEFAULT 0;

UPDATE project_tasks SET resolution_code = 1 WHERE task_id = 1;
UPDATE project_tasks SET feedback_score = 5 WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN owner_team_id INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);

UPDATE projects SET owner_team_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET owner_team_id = 2 WHERE title = 'Q4 Sales Drive';

ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INT DEFAULT 40;
ALTER TABLE project_members ADD COLUMN vacation_dates TEXT;

UPDATE project_members SET weekly_capacity_hours = 40 WHERE user_id = 1;
UPDATE project_members SET weekly_capacity_hours = 20 WHERE user_id = 2;

ALTER TABLE departments ADD COLUMN cost_allocation_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN manager_bonus_eligible BOOLEAN DEFAULT FALSE;

UPDATE departments SET cost_allocation_rate = 0.05 WHERE internal_code = 'ENG-01';
UPDATE departments SET cost_allocation_rate = 0.02 WHERE internal_code = 'SAL-01';

ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN mfa_secret VARCHAR(100);

UPDATE users_auth SET mfa_enabled = TRUE WHERE username = 'manager_bob';
UPDATE users_auth SET mfa_enabled = FALSE WHERE username = 'dev_alice';

ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);

UPDATE project_tasks SET automation_script_path = '/scripts/deploy.sh' WHERE task_id = 1;
UPDATE project_tasks SET automation_script_path = '/scripts/sales.py' WHERE task_id = 2;

ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;

UPDATE projects SET is_public = TRUE WHERE title = 'Cloud Migration';
UPDATE projects SET is_public = FALSE WHERE title = 'Q4 Sales Drive';

ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN fiscal_year_start INT DEFAULT 1;

UPDATE departments SET budget_currency = 'USD' WHERE internal_code = 'ENG-01';
UPDATE departments SET budget_currency = 'USD' WHERE internal_code = 'SAL-01';

ALTER TABLE project_tasks ADD COLUMN sprint_id INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN epics_id INT DEFAULT 0;

UPDATE project_tasks SET sprint_id = 101 WHERE task_id = 1;
UPDATE project_tasks SET sprint_id = 102 WHERE task_id = 2;

ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN session_timeout_minutes INT DEFAULT 30;

UPDATE users_auth SET session_timeout_minutes = 60 WHERE username = 'manager_bob';
UPDATE users_auth SET session_timeout_minutes = 15 WHERE username = 'dev_alice';

ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_visibility BOOLEAN DEFAULT FALSE;

UPDATE projects SET internal_visibility = TRUE WHERE title = 'Cloud Migration';
UPDATE projects SET internal_visibility = TRUE WHERE title = 'Q4 Sales Drive';

ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deletion_reason TEXT;

UPDATE project_tasks SET is_deleted = FALSE WHERE task_id = 1;
UPDATE project_tasks SET is_deleted = FALSE WHERE task_id = 2;

ALTER TABLE departments ADD COLUMN department_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_utilization NUMERIC(5, 2) DEFAULT 0.00;

UPDATE departments SET department_category = 'Technical' WHERE internal_code = 'ENG-01';
UPDATE departments SET department_category = 'Business' WHERE internal_code = 'SAL-01';

ALTER TABLE project_members ADD COLUMN project_role_level INT DEFAULT 1;
ALTER TABLE project_members ADD COLUMN mentor_id INT;

UPDATE project_members SET project_role_level = 5 WHERE user_id = 1;
UPDATE project_members SET project_role_level = 1 WHERE user_id = 2;

ALTER TABLE users_auth ADD COLUMN secondary_department_id INT;
ALTER TABLE users_auth ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';

UPDATE users_auth SET language_preference = 'en' WHERE username = 'manager_bob';
UPDATE users_auth SET language_preference = 'en' WHERE username = 'dev_alice';

ALTER TABLE project_tasks ADD COLUMN work_log_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN is_synchronized BOOLEAN DEFAULT TRUE;

UPDATE project_tasks SET is_synchronized = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_synchronized = TRUE WHERE task_id = 2;

ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7) DEFAULT '#FFFFFF';

UPDATE projects SET color_code = '#0000FF' WHERE title = 'Cloud Migration';
UPDATE projects SET color_code = '#FF0000' WHERE title = 'Q4 Sales Drive'