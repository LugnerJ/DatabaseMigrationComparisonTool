DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_code VARCHAR(10) DEFAULT 'GEN',
    salary_grade SMALLINT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_metadata (
    user_id INTEGER PRIMARY KEY REFERENCES employees(employee_id),
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    preferred_language VARCHAR(5) DEFAULT 'en',
    theme_preference VARCHAR(20) DEFAULT 'light',
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    session_timeout_minutes INTEGER DEFAULT 30
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 3,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    progress_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_metadata TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;

GRANT SELECT ON TABLE employees TO dev_user;
GRANT SELECT, UPDATE ON TABLE project_tasks TO dev_user;
GRANT SELECT ON TABLE projects TO dev_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22');
INSERT INTO users_metadata (user_id, last_login) VALUES (1, CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, budget, owner_id) VALUES (101, 'Cloud Migration', 50000.00, 1);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (1001, 101, 'Data Backup', 2);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (1002, 101, 'Server Setup', 1);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (101, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (101, 2, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE users_metadata ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(6, 2);
ALTER TABLE users_metadata ADD COLUMN security_question TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_metadata ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users_metadata ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN active_status VARCHAR(10);
ALTER TABLE users_metadata ADD COLUMN mfa_secret_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN project_lead_id INTEGER;
ALTER TABLE users_metadata ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN contribution_percentage INTEGER;
ALTER TABLE users_metadata ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 4);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_metadata ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_members ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE users_metadata ADD COLUMN login_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN review_date DATE;
ALTER TABLE users_metadata ADD COLUMN last_action_performed VARCHAR(100);
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN internal_label VARCHAR(50);
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE users_metadata ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN daily_hours_limit NUMERIC(4, 1);
ALTER TABLE users_metadata ADD COLUMN session_browser VARCHAR(100);