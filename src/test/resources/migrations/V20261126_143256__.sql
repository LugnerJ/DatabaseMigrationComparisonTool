DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    head_of_department VARCHAR(150),
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    last_login TIMESTAMP,
    is_enabled BOOLEAN DEFAULT TRUE,
    hire_date DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    is_archived BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    tags VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible_externally BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    department_id INTEGER REFERENCES departments(id),
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    approver_id INTEGER REFERENCES users(id),
    internal_ref_number VARCHAR(100)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_user;
GRANT SELECT ON TABLE departments TO app_user;
GRANT SELECT ON TABLE users TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'San Francisco');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 250000.00, 'New York');

INSERT INTO users (username, email, password_hash, department_id, role) VALUES ('admin_user', 'admin@example.com', 'hashed_pass', 1, 'manager');
INSERT INTO users (username, email, password_hash, department_id, role) VALUES ('dev_user', 'dev@example.com', 'hashed_pass', 1, 'employee');

INSERT INTO projects (name, owner_id, status, budget_allocated) VALUES ('Migration Alpha', 1, 'In Progress', 100000.00);

INSERT INTO project_tasks (project_id, title, status, severity) VALUES (1, 'Schema Creation', 'Active', 'High');
INSERT INTO project_tasks (project_id, title, status, severity) VALUES (1, 'User Setup', 'Pending', 'Medium');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration script initialized.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Waiting for credentials.');

INSERT INTO project_members (project_id, user_id, role_in_project, is_lead) VALUES (1, 1, 'Project Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role_in_project, is_lead) VALUES (1, 2, 'Developer', FALSE);

INSERT INTO project_assignments (project_id, department_id, allocated_percentage, approver_id) VALUES (1, 1, 100, 1);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN configuration_json TEXT;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN version_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN uptime_requirement VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_step VARCHAR(500);
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_result VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_members ADD COLUMN custom_permissions TEXT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN browser_agent VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_status VARCHAR(50);