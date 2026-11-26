DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_bio TEXT,
    preferences_data TEXT,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    security_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    office_location VARCHAR(100),
    contact_phone VARCHAR(20),
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    project_status VARCHAR(50),
    internal_ref_code VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    archive_status BOOLEAN DEFAULT FALSE,
    project_scope TEXT,
    priority_level INTEGER,
    team_capacity INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER,
    notifications_enabled BOOLEAN DEFAULT TRUE,
    remote_access_allowed BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER,
    assigned_mentor_id INTEGER REFERENCES users(user_id),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assignee_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status_code VARCHAR(50),
    progress_percentage INTEGER DEFAULT 0,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2),
    task_description TEXT,
    priority_code VARCHAR(20),
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_billable BOOLEAN DEFAULT TRUE,
    approval_required BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

INSERT INTO users (username, email, is_admin) VALUES ('admin_user', 'admin@corp.com', TRUE);
INSERT INTO users (username, email, is_admin) VALUES ('manager_user', 'manager@corp.com', FALSE);
INSERT INTO projects (project_name, owner_id, budget, project_status) VALUES ('Alpha Migration', 1, 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, assignee_id) SELECT project_id, 'Setup DB', 2 FROM projects LIMIT 1;
INSERT INTO project_members (project_id, user_id, role_name) SELECT project_id, 2, 'Developer' FROM projects LIMIT 1;

ALTER TABLE users ADD COLUMN department_name VARCHAR(255);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN hourly_rate DECIMAL(10, 2);
ALTER TABLE users ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN security_category VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_per_week DECIMAL(5, 2);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skills_summary TEXT;
ALTER TABLE project_members ADD COLUMN clearance_verified BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_project_status ON projects(project_status);
CREATE INDEX idx_task_status ON project_tasks(status_code);
CREATE INDEX idx_user_admin ON users(is_admin);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_archive ON projects(archive_status);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_code);
CREATE INDEX idx_members_role ON project_members(role_name);
CREATE INDEX idx_users_dept ON users(department_code);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_progress ON project_tasks(progress_percentage);
CREATE INDEX idx_members_lead ON project_members(is_lead);
CREATE INDEX idx_users_id ON users(user_id);
CREATE INDEX idx_projects_id ON projects(project_id);
CREATE INDEX idx_tasks_id ON project_tasks(task_id);
CREATE INDEX idx_members_id ON project_members(membership_id);
CREATE INDEX idx_tasks_billable ON project_tasks(is_billable);
CREATE INDEX idx_users_login ON users(last_login);
CREATE INDEX idx_projects_created ON projects(last_updated)