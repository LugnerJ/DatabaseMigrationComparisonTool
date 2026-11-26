DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    salary_grade INTEGER,
    emergency_contact_name VARCHAR(255)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    joined_date DATE,
    security_clearance_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    client_contact VARCHAR(255),
    estimated_cost NUMERIC(18, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    status_code VARCHAR(50),
    due_date TIMESTAMP,
    priority_level INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    user_context VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO system_admin;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 350000.00);

INSERT INTO users (username, email, dept_id, salary_grade) VALUES ('alice_eng', 'alice@company.com', 1, 5);
INSERT INTO users (username, email, dept_id, salary_grade) VALUES ('bob_des', 'bob@company.com', 2, 4);
INSERT INTO users (username, email, dept_id, salary_grade) VALUES ('charlie_mkt', 'charlie@company.com', 3, 3);

INSERT INTO projects (project_name, priority_score, estimated_cost) VALUES ('Database Migration', 10, 50000.00);
INSERT INTO projects (project_name, priority_score, estimated_cost) VALUES ('UI Refresh', 8, 25000.00);

INSERT INTO tasks (project_id, assignee_id, task_description, status_code, priority_level) VALUES (1, 1, 'Analyze schema', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, assignee_id, task_description, status_code, priority_level) VALUES (2, 2, 'Sketch wireframes', 'OPEN', 2);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE team_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE team_members ADD COLUMN project_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_start_date DATE;
ALTER TABLE users ADD COLUMN address_street VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE team_members ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN allocation_end_date DATE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN social_security_last4 INTEGER;
ALTER TABLE team_members ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN system_component VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_percent INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN process_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE users ADD COLUMN security_question VARCHAR(500);
ALTER TABLE team_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN home_address VARCHAR(500);
ALTER TABLE team_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN tags_array VARCHAR(100)[];
ALTER TABLE task_comments ADD COLUMN edit_history_json TEXT;
ALTER TABLE audit_logs ADD COLUMN source_app VARCHAR(100)