DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user_role;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit DECIMAL(12, 2)
);

CREATE TABLE app_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferences_settings TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_id INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES app_users(user_id),
    estimated_hours DECIMAL(5, 2),
    completion_status VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_affected VARCHAR(100),
    performed_by VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT ON audit_logs TO app_admin;

GRANT SELECT ON departments TO app_user_role;
GRANT SELECT ON app_users TO app_user_role;
GRANT SELECT, UPDATE ON user_profiles TO app_user_role;
GRANT SELECT ON projects TO app_user_role;
GRANT SELECT ON project_members TO app_user_role;
GRANT SELECT, UPDATE ON project_tasks TO app_user_role;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00);
INSERT INTO departments VALUES (3, 'HR', 100000.00);
INSERT INTO departments VALUES (4, 'Sales', 300000.00);
INSERT INTO departments VALUES (5, 'Operations', 400000.00);

INSERT INTO app_users (user_id, username, email, dept_id) VALUES (101, 'alice_dev', 'alice@company.com', 1);
INSERT INTO app_users (user_id, username, email, dept_id) VALUES (102, 'bob_mkt', 'bob@company.com', 2);
INSERT INTO app_users (user_id, username, email, dept_id) VALUES (103, 'charlie_hr', 'charlie@company.com', 3);
INSERT INTO app_users (user_id, username, email, dept_id) VALUES (104, 'dave_sales', 'dave@company.com', 4);
INSERT INTO app_users (user_id, username, email, dept_id) VALUES (105, 'eve_ops', 'eve@company.com', 5);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-06-01', 2, 102);
INSERT INTO projects VALUES (1003, 'Recruitment Drive', '2023-03-01', '2023-09-01', 3, 103);
INSERT INTO projects VALUES (1004, 'Market Expansion', '2023-04-01', '2023-12-01', 4, 104);
INSERT INTO projects VALUES (1005, 'Workflow Optimization', '2023-05-01', '2023-11-01', 5, 105);

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup VPC', 1, 101, 20.0, 'In Progress');
INSERT INTO project_tasks VALUES (5002, 1001, 'Migrate DB', 1, 101, 40.0, 'Pending');
INSERT INTO project_tasks VALUES (5003, 1002, 'Logo Design', 2, 102, 15.5, 'Completed');
INSERT INTO project_tasks VALUES (5004, 1003, 'Interview Candidates', 3, 103, 10.0, 'In Progress');
INSERT INTO project_tasks VALUES (5005, 1004, 'Contact Leads', 2, 104, 50.0, 'Pending');
INSERT INTO project_tasks VALUES (5006, 1005, 'Audit Procedures', 3, 105, 30.0, 'Pending');
INSERT INTO project_tasks VALUES (5007, 1001, 'Load Test', 1, 101, 25.0, 'Pending');
INSERT INTO project_tasks VALUES (5008, 1002, 'Web Banner', 2, 102, 5.0, 'In Progress');
INSERT INTO project_tasks VALUES (5009, 1004, 'Close Deals', 1, 104, 80.0, 'Pending');
INSERT INTO project_tasks VALUES (5010, 1005, 'Draft Reports', 3, 105, 20.0, 'Completed');

INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('INSERT', 'departments', 'admin', 'Populated initial depts');
INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('INSERT', 'app_users', 'admin', 'Created base users');
INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Initialized projects');
INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('INSERT', 'project_tasks', 'admin', 'Initialized tasks');
INSERT INTO audit_logs (action_type, table_affected, performed_by, details) VALUES ('CREATE_USER', 'users', 'admin', 'Setup admin and user roles');

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ALTER COLUMN priority_label SET DEFAULT 'low';
ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(5, 2) DEFAULT 0.0;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10) DEFAULT 'INFO';
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);