DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    last_login TIMESTAMP,
    profile_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_assignment VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT employee_role TO bob_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT, UPDATE ON projects TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, dept_id, role_name) VALUES ('alice', 'alice@company.com', 1, 'manager');
INSERT INTO users (username, email, dept_id, role_name) VALUES ('bob', 'bob@company.com', 1, 'employee');
INSERT INTO projects (title, description, owner_id, status) VALUES ('System Migration', 'Migrate DB to Postgres 16', 1, 'active');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, details) VALUES (1, 'Setup Schema', 2, 5, 'Create tables and users');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN sso_identifier VARCHAR(100);
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN confidential_data_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE departments ADD COLUMN local_holiday_calendar VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN related_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN cert_expiry_date DATE;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100)