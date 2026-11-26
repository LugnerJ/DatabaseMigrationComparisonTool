DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice;
DROP USER IF EXISTS bob;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    preferences VARCHAR(500),
    bio TEXT,
    location VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    department VARCHAR(100),
    priority INTEGER DEFAULT 1,
    tags VARCHAR(255),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    difficulty_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    milestone_name VARCHAR(100),
    qa_required BOOLEAN DEFAULT TRUE,
    resolution_details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE(status, actual_hours, resolution_details) ON project_tasks TO developer_role;

GRANT manager_role TO alice;
GRANT developer_role TO bob;

INSERT INTO user_profiles (username, full_name, email, location) VALUES ('alice', 'Alice Manager', 'alice@company.com', 'New York');
INSERT INTO user_profiles (username, full_name, email, location) VALUES ('bob', 'Bob Developer', 'bob@company.com', 'Berlin');

INSERT INTO projects (name, description, status, manager_id) VALUES ('Alpha Project', 'Core infrastructure', 'In Progress', 1);
INSERT INTO projects (name, description, status, manager_id) VALUES ('Beta Project', 'Frontend migration', 'Planning', 1);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Setup DB', 'Done', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'API Design', 'Pending', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Documentation', 'Pending', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Security Audit', 'Pending', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'UI Components', 'Pending', 2);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_members ADD COLUMN external_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'internal';
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_weight INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE user_profiles ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approval_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE projects ADD COLUMN legal_entity VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN primary_team VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN shift_pattern VARCHAR(20);