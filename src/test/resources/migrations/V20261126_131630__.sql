DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_date TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    user_metadata TEXT,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    head_of_department INTEGER REFERENCES users_auth(user_id),
    department_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER,
    project_documentation TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_user_id INTEGER REFERENCES users_auth(user_id),
    due_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE,
    task_priority VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT,
    is_flagged BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(100),
    category_code VARCHAR(50),
    security_clearance_level INTEGER,
    dependency_task_id INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('admin_user', 'admin@example.com', 'hash_data');
INSERT INTO company_departments (department_name, location_code) VALUES ('Engineering', 'B01');
INSERT INTO projects (project_title, department_id, project_status) VALUES ('Migration Project', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, task_priority) VALUES (1, 'Refactor DB schema', 'High');

ALTER TABLE users_auth ADD COLUMN temporary_login_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN login_attempts_reset_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE company_departments ADD COLUMN region_office VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_user_email ON users_auth(email_address);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to_user_id);
CREATE INDEX idx_membership_user ON project_members(user_id);

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester', 'tester@example.com', 'hash_data');
INSERT INTO company_departments (department_name, location_code) VALUES ('Operations', 'C01');
INSERT INTO projects (project_title, department_id, project_status) VALUES ('New UI Design', 2, 'Planning');
INSERT INTO project_tasks (project_id, task_description, task_priority) VALUES (2, 'Mockup creation', 'Medium');

UPDATE users_auth SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET project_status = 'Completed' WHERE project_title = 'Migration Project';
UPDATE project_tasks SET quality_score = 10 WHERE task_priority = 'High';

ALTER TABLE users_auth ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('dev_lead', 'dev@example.com', 'hash_data');
INSERT INTO company_departments (department_name, location_code) VALUES ('Security', 'S01');

UPDATE company_departments SET budget_allocation = 50000.00 WHERE department_name = 'Engineering';
UPDATE company_departments SET budget_allocation = 30000.00 WHERE department_name = 'Operations';
UPDATE company_departments SET budget_allocation = 20000.00 WHERE department_name = 'Security';

ALTER TABLE users_auth ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE company_departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(20);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Developer');

UPDATE project_tasks SET task_priority = 'Low' WHERE task_id = 2;
UPDATE projects SET target_market = 'Internal' WHERE project_id = 1;
UPDATE projects SET target_market = 'External' WHERE project_id = 2;

ALTER TABLE users_auth ADD COLUMN social_login_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN confidential_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_members ADD COLUMN primary_contact_method VARCHAR(50);

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('manager', 'mgr@example.com', 'hash_data');
INSERT INTO company_departments (department_name, location_code) VALUES ('Support', 'T01');

UPDATE project_tasks SET verification_needed = FALSE WHERE task_priority = 'Low';
UPDATE company_departments SET is_remote_friendly = FALSE WHERE department_name = 'Security';
UPDATE users_auth SET last_login_date = CURRENT_TIMESTAMP WHERE username = 'admin_user';

ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN sprint_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE company_departments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_seat_number VARCHAR(10);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 3, 'Security Analyst');
INSERT INTO project_tasks (project_id, task_description, task_priority) VALUES (1, 'Hardening the system', 'High');

UPDATE projects SET sprint_cycle_days = 14 WHERE project_id = 1;
UPDATE projects SET sprint_cycle_days = 7 WHERE project_id = 2;
UPDATE users_auth SET preferred_language = 'en' WHERE username = 'admin_user';
UPDATE company_departments SET compliance_standard = 'ISO27001' WHERE department_name = 'Security';

ALTER TABLE users_auth ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN git_commit_sha VARCHAR(64);
ALTER TABLE company_departments ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 1, 'Product Owner');
UPDATE projects SET repository_url = 'https://github.com/example/repo' WHERE project_id = 1;
UPDATE projects SET repository_url = 'https://github.com/example/ui' WHERE project_id = 2;

COMMIT;