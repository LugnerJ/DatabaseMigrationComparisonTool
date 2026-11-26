DROP TABLE IF EXISTS project_comments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS user_alice;
DROP USER IF EXISTS user_bob;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_comments (
    comment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    comment_body TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_allocated INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON tasks TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO users VALUES (1, 'alice', 'alice@company.com', 1, TRUE, CURRENT_TIMESTAMP, 'Senior Manager');
INSERT INTO projects VALUES (101, 'Alpha Project', 1, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO tasks VALUES (1, 101, 1, 'Setup DB', 'Initialize Postgres', 1, '2023-02-01 17:00:00');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE users RENAME COLUMN bio TO profile_summary;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_assignments RENAME COLUMN completed TO is_finished;
ALTER TABLE tasks RENAME COLUMN priority TO task_priority;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN hiring_date DATE;
ALTER TABLE tasks ADD COLUMN category_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN assigned_role_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN owner_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE users ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE users ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN automated_test_status VARCHAR(20);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN alarm_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN insurance_policy_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_id VARCHAR(50);
ALTER TABLE users ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN water_consumption_target INTEGER;
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN cleanup_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN downtime_impact VARCHAR(20);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE tasks ADD COLUMN error_code_ref VARCHAR(20);
ALTER TABLE users ADD COLUMN bio_summary_length INTEGER;
ALTER TABLE departments ADD COLUMN fire_extinguisher_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN key_card_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN peer_review_id VARCHAR(20);
ALTER TABLE users ADD COLUMN is_on_vacation BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN waste_disposal_protocol VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE tasks ADD COLUMN completion_verification_code VARCHAR(20)