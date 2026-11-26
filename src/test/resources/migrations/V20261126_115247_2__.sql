DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    headcount_target INTEGER
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    job_title VARCHAR(100),
    access_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    lead_id INTEGER REFERENCES users_profiles(user_id),
    description TEXT,
    priority_rank INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50),
    compliance_required BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER,
    is_achieved BOOLEAN DEFAULT FALSE,
    notes TEXT,
    milestone_order INTEGER,
    responsible_staff_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_complete BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    start_date DATE,
    end_date DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_control_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN internal_id_number VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reference_link VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN sender_ip VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN is_thread_starter BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN audit_trail_info TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_link VARCHAR(512);
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN estimated_cost_impact NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN signoff_user_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_priority VARCHAR(20)