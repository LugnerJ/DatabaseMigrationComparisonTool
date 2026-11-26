DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    is_template BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    contribution_score INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    category VARCHAR(100),
    complexity_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_id INTEGER,
    assignment_type VARCHAR(50),
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    manager_approval BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_manager;

GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;
GRANT SELECT ON project_assignments TO project_analyst;
GRANT SELECT ON users TO project_analyst;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_reference_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);

ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE project_members ADD COLUMN extra_data_notes TEXT;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO projects (project_name, status, budget) VALUES ('Legacy Migration', 'Planning', 50000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Cloud Deployment', 'Active', 125000.50);
INSERT INTO projects (project_name, status, budget) VALUES ('Data Warehouse', 'In-Progress', 75000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Analysis', 'Done');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Schema Mapping', 'In-Progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Networking Setup', 'Pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Pipeline Construction', 'New');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Data Extraction', 'New');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Load Testing', 'New');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Acceptance', 'New');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Security Audit', 'New');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Visualization Layer', 'New');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation', 'New');