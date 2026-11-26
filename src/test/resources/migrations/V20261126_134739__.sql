DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    employee_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 1,
    is_confidential BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    access_level VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    tags VARCHAR(255),
    notes TEXT,
    external_reference VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
INSERT INTO users (username, email, department, employee_level) VALUES ('admin', 'admin@example.com', 'IT', 10);
INSERT INTO users (username, email, department, employee_level) VALUES ('dev_lead', 'lead@example.com', 'Dev', 8);
INSERT INTO projects (project_name, description, budget, status, owner_id) VALUES ('Alpha', 'Migration project', 50000.00, 'Active', 1);
INSERT INTO projects (project_name, description, budget, status, owner_id) VALUES ('Beta', 'Security Audit', 25000.00, 'Planning', 2);
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 1, 'Manager', 'Admin');
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 2, 'Developer', 'ReadWrite');
INSERT INTO project_tasks (project_id, assigned_to, task_title, description, created_by) VALUES (1, 2, 'Setup DB', 'Initialize base schema', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_title, description, created_by) VALUES (1, 2, 'Write Migration', 'Create SQL migration file', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_title, description, created_by) VALUES (2, 2, 'Initial Assessment', 'Audit current DB permissions', 1);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_DATE;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0.00;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Contributor';
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN created_by SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN access_level SET DEFAULT 'Read';
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_audit_date DATE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN legal_compliance_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_url TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_members ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50) DEFAULT 'Open';
ALTER TABLE project_members ADD COLUMN assignment_end_date DATE;
ALTER TABLE users ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_members ADD COLUMN skills_summary TEXT;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_person_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN internal_rating INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100)