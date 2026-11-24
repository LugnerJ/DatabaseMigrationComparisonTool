DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_user;
INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Database Migration', 1, 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Schema design', 'Drafting tables', 1, 10);
INSERT INTO project_tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Security setup', 'Defining user roles', 1, 5);
INSERT INTO project_tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Data integrity', 'Constraints and types', 2, 8);
INSERT INTO project_tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Validation', 'Testing the migration', 3, 12);
INSERT INTO project_tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Docs', 'Write documentation', 4, 4);
ALTER TABLE users ADD COLUMN bio VARCHAR(1000);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_date DATE;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_notes VARCHAR(1000);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users ADD COLUMN employment_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN portfolio_group VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN incident_report_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log VARCHAR(500);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE users ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN impact_analysis VARCHAR(1000)