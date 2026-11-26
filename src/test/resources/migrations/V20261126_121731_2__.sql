DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    role_level INTEGER DEFAULT 1,
    hire_date DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences VARCHAR(2000)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_title VARCHAR(100),
    access_level INTEGER
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO users (user_id, username, email, department_id, role_level) VALUES (101, 'admin_user', 'admin@corp.com', 1, 10);
INSERT INTO users (user_id, username, email, department_id, role_level) VALUES (102, 'dev_one', 'dev1@corp.com', 1, 5);
INSERT INTO users (user_id, username, email, department_id, role_level) VALUES (103, 'mkt_one', 'mkt1@corp.com', 2, 5);
INSERT INTO projects (project_id, project_name, owner_id, priority, status) VALUES (1, 'Cloud Migration', 101, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, owner_id, priority, status) VALUES (2, 'Q4 Campaign', 103, 2, 'Planning');
INSERT INTO tasks (task_id, project_id, assigned_user_id, title, estimated_hours, complexity_score) VALUES (1, 1, 102, 'Refactor Auth', 40, 8);
INSERT INTO tasks (task_id, project_id, assigned_user_id, title, estimated_hours, complexity_score) VALUES (2, 1, 102, 'Database Indexing', 20, 5);
INSERT INTO tasks (task_id, project_id, assigned_user_id, title, estimated_hours, complexity_score) VALUES (3, 2, 103, 'Market Research', 15, 3);
INSERT INTO project_members (project_id, user_id, role_title, access_level) VALUES (1, 102, 'Lead Developer', 3);
INSERT INTO project_members (project_id, user_id, role_title, access_level) VALUES (2, 103, 'Manager', 2);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_members ADD COLUMN hours_contributed INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN fiscal_quarter VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN bug_tracking_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(200);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN daily_standup_attended BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN unit_prefix VARCHAR(5);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN sponsorship_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_channel_preference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN mentorship_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN peer_review_rating INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255)