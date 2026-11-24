DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(completed) ON project_tasks TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@example.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@example.com', 1);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Alpha Project', 50000.00, '2023-01-01', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Setup DB', 'Initialize the database schema for the new application', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'API Skeleton', 'Create the basic REST API endpoints', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 1, 'Review requirements', 'Ensure all business logic is mapped', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Documentation', 'Draft the technical documentation', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 1, 'Finalize Budget', 'Submit the final budget report', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Unit Testing', 'Write comprehensive unit tests', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'CI/CD Pipeline', 'Configure GitLab CI/CD', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 1, 'Stakeholder Meeting', 'Present status to stakeholders', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Optimization', 'Improve query performance', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 1, 'Project Signoff', 'Formally close the project phase', 1);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2) DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2) DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferences TEXT;
ALTER TABLE departments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN metadata_data TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE user_profiles ADD COLUMN access_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_clearance VARCHAR(50)