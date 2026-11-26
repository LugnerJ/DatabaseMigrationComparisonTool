DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO migration_manager;
GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON organization_departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO organizations (org_id, org_name) VALUES (1, 'Tech Corp International');
INSERT INTO organization_departments (dept_id, org_id, dept_name, budget_limit) VALUES (101, 1, 'Engineering', 500000.00);
INSERT INTO user_profiles (user_id, username, email) VALUES (1001, 'admin_user', 'admin@example.com');
INSERT INTO projects (project_id, dept_id, project_name, priority_level) VALUES (5001, 101, 'Cloud Migration', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours) VALUES (9001, 5001, 'Refactor legacy code base', 120);

ALTER TABLE system_logs ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10) DEFAULT 'OPEN';
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10) DEFAULT 'US-WEST';
ALTER TABLE organization_departments ADD COLUMN floor_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE system_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE organization_departments ADD COLUMN head_count_target INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE organizations ADD COLUMN corporate_address TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE organization_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(200);
ALTER TABLE system_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE organizations ADD COLUMN founding_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE organization_departments ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(200);
ALTER TABLE system_logs ADD COLUMN error_code INTEGER;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE organization_departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(50)