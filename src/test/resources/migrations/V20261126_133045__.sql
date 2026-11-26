DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_prod;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE ROLE app_user_prod WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user_prod;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Research', 'RND');

INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('alice_dev', 'alice@company.com', 'Alice', 'Engineer', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('bob_mgr', 'bob@company.com', 'Bob', 'Manager', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('charlie_hr', 'charlie@company.com', 'Charlie', 'HR', 2);

INSERT INTO projects (project_name, description, budget, dept_id) VALUES ('Alpha', 'Core infrastructure', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, dept_id) VALUES ('Beta', 'Market analysis', 25000.00, 3);
INSERT INTO projects (project_name, description, budget, dept_id) VALUES ('Gamma', 'Internal tools', 15000.00, 1);

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_level) VALUES (1, 1, 'Database Schema Design', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_level) VALUES (1, 1, 'API Integration', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_level) VALUES (2, 3, 'Draft Presentation', 1);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;

UPDATE departments SET office_location = 'Building A' WHERE dept_code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE dept_code = 'HR';
UPDATE projects SET target_market = 'Global' WHERE project_name = 'Alpha';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_title = 'Database Schema Design';
UPDATE user_profiles SET internal_rank = 5 WHERE username = 'bob_mgr';

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Project Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Coordinator');

CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action_desc TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action_desc) VALUES ('Initial setup completed');
INSERT INTO audit_log (action_desc) VALUES ('Roles assigned');
INSERT INTO audit_log (action_desc) VALUES ('Data tables populated');
INSERT INTO audit_log (action_desc) VALUES ('Constraint validations ready');
INSERT INTO audit_log (action_desc) VALUES ('System ready for operations');