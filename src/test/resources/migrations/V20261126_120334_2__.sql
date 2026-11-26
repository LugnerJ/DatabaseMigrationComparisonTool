DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(10),
    security_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    status VARCHAR(50),
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES users(user_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO users (username, email, full_name, department_code) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, start_date, budget, project_code) VALUES ('Alpha Migration', '2023-01-01', 50000.00, 'PROJ-001');
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Database Initialization', 1);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial migration step completed.', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 1);
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN legal_terms_summary TEXT;
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN project_history TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN related_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE users ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50)