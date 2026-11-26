DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_service_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    preferred_language VARCHAR(10),
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_system(user_id),
    client_name VARCHAR(255),
    priority INTEGER,
    region VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    external_reference_code VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(100),
    joined_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    reporting_line_manager_id INTEGER,
    special_access_token VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_details TEXT,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    severity_level VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    last_status_update TIMESTAMP,
    created_by INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assignment_type VARCHAR(50),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_days INTEGER,
    supervisor_id INTEGER REFERENCES users_system(user_id),
    review_date DATE,
    performance_score INTEGER,
    comments TEXT,
    archive_status BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_service_user;

GRANT SELECT ON users_system TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO users_system (username, email, department) VALUES ('admin_root', 'admin@corp.internal', 'IT');
INSERT INTO projects (project_name, manager_id) VALUES ('Alpha Integration', 1);

CREATE INDEX idx_user_email ON users_system(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_member_project ON project_members(project_id);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE users_system ADD COLUMN employee_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_log TEXT;
ALTER TABLE users_system ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_account_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;