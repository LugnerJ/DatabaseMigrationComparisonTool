DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS data_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    location_city VARCHAR(100),
    head_of_department VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    office_room_number INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT DEFAULT 'iAmAHighlySecure!Password!1',
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'active',
    last_login_attempt TIMESTAMP,
    failed_login_count INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    biography TEXT,
    skills TEXT[],
    linkedin_profile_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en',
    theme_preference VARCHAR(20) DEFAULT 'light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES users(id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    tags TEXT[],
    documentation_path VARCHAR(1000)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    completion_percentage INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_by INTEGER REFERENCES users(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    contribution_weight FLOAT DEFAULT 1.0,
    UNIQUE(project_id, user_id)
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE data_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON users TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT analyst_role TO data_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE users ADD COLUMN reporting_manager_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN employee_grade INTEGER;
ALTER TABLE users ADD COLUMN work_email VARCHAR(255);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN primary_timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_name VARCHAR(100);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code_reference VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_notes TEXT;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN is_external_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN holiday_calendar_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);