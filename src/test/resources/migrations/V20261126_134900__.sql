DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS logs;

DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50) DEFAULT 'user',
    internal_ref_id INTEGER,
    timezone VARCHAR(100) DEFAULT 'UTC',
    security_level INTEGER DEFAULT 1,
    backup_email VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    profile_picture_path TEXT,
    bio TEXT,
    terms_accepted BOOLEAN DEFAULT FALSE,
    terms_accepted_at TIMESTAMP,
    mfa_enabled BOOLEAN DEFAULT FALSE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    office_floor INTEGER,
    cost_center_id VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contact_phone VARCHAR(20),
    contact_email VARCHAR(255),
    description TEXT
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    current_status VARCHAR(50),
    reports_to INTEGER,
    job_title VARCHAR(100),
    work_location VARCHAR(100),
    employment_type VARCHAR(50),
    full_time_equivalent NUMERIC(3, 2),
    remote_eligible BOOLEAN DEFAULT FALSE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    ssn_last4 VARCHAR(4),
    annual_leave_days INTEGER,
    sick_leave_days INTEGER,
    training_required BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    contract_number VARCHAR(100),
    documentation_url TEXT,
    jira_link TEXT,
    github_repo TEXT,
    sla_hours INTEGER,
    risk_level VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_critical BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    parent_task_id INTEGER,
    complexity_score INTEGER,
    tags VARCHAR(255),
    comments TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_logged INTEGER,
    log_date DATE,
    description TEXT,
    approved_by INTEGER REFERENCES users(user_id),
    approval_date TIMESTAMP,
    is_synced BOOLEAN DEFAULT FALSE
);

CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    actor_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    target_id INTEGER,
    payload TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    server_node VARCHAR(50),
    error_code VARCHAR(20),
    is_critical BOOLEAN DEFAULT FALSE,
    request_id UUID
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE logs ALTER COLUMN log_id SET DEFAULT nextval('logs_log_id_seq');
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_details ALTER COLUMN training_required SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_critical SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN is_billable SET DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_synced SET DEFAULT FALSE;
ALTER TABLE logs ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN mfa_enabled SET DEFAULT FALSE;
ALTER TABLE employee_details ALTER COLUMN remote_eligible SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 'MEDIUM';
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE logs ALTER COLUMN is_critical SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN login_attempts SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN role SET DEFAULT 'user';
ALTER TABLE departments ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN task_status SET DEFAULT 'TODO';
ALTER TABLE employee_details ALTER COLUMN employment_type SET DEFAULT 'FULL_TIME';
ALTER TABLE users ALTER COLUMN timezone SET DEFAULT 'UTC';
ALTER TABLE logs ALTER COLUMN actor_id SET DEFAULT NULL;
ALTER TABLE projects ALTER COLUMN sla_hours SET DEFAULT 40;
ALTER TABLE users ALTER COLUMN terms_accepted SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN risk_level SET DEFAULT 'LOW'