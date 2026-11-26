DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS auditor_role;
DROP USER IF EXISTS alice;
DROP USER IF EXISTS bob;
DROP USER IF EXISTS charlie;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    priority INTEGER DEFAULT 1
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE auditor_role;
CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER charlie WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice;
GRANT developer_role TO bob;
GRANT auditor_role TO charlie;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON departments TO auditor_role;
GRANT SELECT ON users TO auditor_role;
GRANT SELECT ON projects TO auditor_role;
GRANT SELECT ON project_members TO auditor_role;
GRANT SELECT ON project_tasks TO auditor_role;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO users (username, email, dept_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Database Migration', 'Migrate to PG 16', CURRENT_DATE, 1, 'In Progress');
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Marketing Campaign', 'Q4 Strategy', CURRENT_DATE, 3, 'Planning');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Schema Design', 1, CURRENT_TIMESTAMP + INTERVAL '7 days', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Data Migration', 2, CURRENT_TIMESTAMP + INTERVAL '14 days', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (1, 'Performance Testing', 1, CURRENT_TIMESTAMP + INTERVAL '21 days', 3);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (2, 'Design Banners', 3, CURRENT_TIMESTAMP + INTERVAL '30 days', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority) VALUES (2, 'Client Meeting', 3, CURRENT_TIMESTAMP + INTERVAL '35 days', 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN regional_office BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_score INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_country VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_used INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE project_members ADD COLUMN project_access_level INTEGER;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE users ADD COLUMN access_rights_code INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN bonus_tier INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN work_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_info TEXT;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN daily_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN resolution_time_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN marketing_summary TEXT;
ALTER TABLE users ADD COLUMN security_question_id INTEGER;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE project_members ADD COLUMN hourly_bill_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN client_satisfaction_score INTEGER;
ALTER TABLE users ADD COLUMN last_access_ip VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_sequence_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set_used TEXT;
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(50)