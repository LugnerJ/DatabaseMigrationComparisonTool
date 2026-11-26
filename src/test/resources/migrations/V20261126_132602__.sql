DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app_user;

CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    country_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES company_locations(location_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES company_departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_title VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    details TEXT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_locations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT ON audit_logs TO service_app_user;

INSERT INTO company_locations VALUES (1, 'New York Headquarters', 'US', TRUE);
INSERT INTO company_locations VALUES (2, 'Berlin Office', 'DE', TRUE);
INSERT INTO company_locations VALUES (3, 'Tokyo Hub', 'JP', TRUE);
INSERT INTO company_locations VALUES (4, 'London Branch', 'UK', TRUE);
INSERT INTO company_locations VALUES (5, 'Paris Center', 'FR', TRUE);

INSERT INTO company_departments VALUES (10, 'Engineering', 1, 500000.00);
INSERT INTO company_departments VALUES (20, 'Human Resources', 1, 150000.00);
INSERT INTO company_departments VALUES (30, 'Operations', 2, 300000.00);
INSERT INTO company_departments VALUES (40, 'Sales', 3, 200000.00);
INSERT INTO company_departments VALUES (50, 'Marketing', 4, 250000.00);

INSERT INTO users_profiles VALUES (100, 'Alice Manager', 'alice@company.com', 10, CURRENT_TIMESTAMP);
INSERT INTO users_profiles VALUES (101, 'Bob Engineer', 'bob@company.com', 10, CURRENT_TIMESTAMP);
INSERT INTO users_profiles VALUES (102, 'Charlie Sales', 'charlie@company.com', 40, CURRENT_TIMESTAMP);
INSERT INTO users_profiles VALUES (103, 'David Marketing', 'david@company.com', 50, CURRENT_TIMESTAMP);
INSERT INTO users_profiles VALUES (104, 'Eve Operations', 'eve@company.com', 30, CURRENT_TIMESTAMP);

INSERT INTO projects VALUES (1, 'Cloud Migration', 100, '2023-01-01', '2024-01-01', 'ACTIVE');
INSERT INTO projects VALUES (2, 'Website Overhaul', 100, '2023-06-01', '2024-06-01', 'PLANNING');
INSERT INTO projects VALUES (3, 'HR Automation', 104, '2023-02-01', '2023-12-01', 'ACTIVE');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead Developer');
INSERT INTO project_members VALUES (2, 1, 102, 'Account Manager');
INSERT INTO project_members VALUES (3, 3, 104, 'Project Lead');

INSERT INTO project_tasks VALUES (1, 1, 'Setup Kubernetes Cluster', 1, 101);
INSERT INTO project_tasks VALUES (2, 1, 'Configure Networking', 2, 101);
INSERT INTO project_tasks VALUES (3, 3, 'Define Workflow Requirements', 1, 104);

ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE company_locations ADD COLUMN office_sqft INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN office_address TEXT;
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;