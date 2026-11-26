DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    full_name VARCHAR(150),
    bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    category VARCHAR(100),
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Initial Project', 'Migration Project', 1, 50000.00, 'Planning');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Setup Database', 'In Progress', 'High');
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 1, 'Owner', 10);
ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN can_approve_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(15);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_role_desc TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE users ADD COLUMN suffix VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN last_contribution TIMESTAMP;
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN department_origin VARCHAR(50);
ALTER TABLE tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_members ADD COLUMN session_id UUID;
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN workflow_stage INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_members ADD COLUMN task_limit_per_day INTEGER;
ALTER TABLE project_members ADD COLUMN override_permissions BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN access_token VARCHAR(255);
ALTER TABLE users ADD COLUMN login_history TEXT;
ALTER TABLE projects ADD COLUMN milestone_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN dashboard_visibility BOOLEAN DEFAULT TRUE