DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    hire_date DATE,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_rank INTEGER,
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    achievement_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_user_id INTEGER REFERENCES users(user_id),
    estimated_duration INTEGER,
    actual_duration INTEGER,
    task_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    entry_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    worker_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO departments (dept_id, dept_name, dept_code, budget_allocation) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget_allocation) VALUES (2, 'Marketing', 'MKT', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget_allocation) VALUES (3, 'Human Resources', 'HR', 100000.00);

INSERT INTO users (user_id, username, email, dept_id, is_active, access_level, hire_date) VALUES (101, 'jdoe', 'jdoe@corp.com', 1, TRUE, 5, '2020-01-15');
INSERT INTO users (user_id, username, email, dept_id, is_active, access_level, hire_date) VALUES (102, 'asmith', 'asmith@corp.com', 1, TRUE, 3, '2021-03-22');
INSERT INTO users (user_id, username, email, dept_id, is_active, access_level, hire_date) VALUES (103, 'bwayne', 'bwayne@corp.com', 2, TRUE, 2, '2022-06-01');

INSERT INTO projects (project_id, project_name, manager_id, start_date, end_date, status, priority_rank, total_estimated_hours) VALUES (1, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 2000);
INSERT INTO projects (project_id, project_name, manager_id, start_date, end_date, status, priority_rank, total_estimated_hours) VALUES (2, 'Web Portal', 102, '2023-05-01', '2023-11-01', 'PLANNED', 2, 800);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, achievement_percentage) VALUES (1, 1, 'Architecture Design', '2023-02-01', TRUE, 100);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, achievement_percentage) VALUES (2, 1, 'Database Setup', '2023-04-01', TRUE, 100);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, achievement_percentage) VALUES (3, 1, 'API Deployment', '2023-08-01', FALSE, 45);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_user_id, estimated_duration, actual_duration, task_status) VALUES (1, 1, 'Review Schema', 102, 40, 35, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_user_id, estimated_duration, actual_duration, task_status) VALUES (2, 1, 'Setup Instances', 101, 80, 72, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_user_id, estimated_duration, actual_duration, task_status) VALUES (3, 1, 'Write Documentation', 102, 120, 0, 'IN_PROGRESS');

INSERT INTO project_assignments (entry_id, task_id, worker_id, is_verified) VALUES (1, 1, 102, TRUE);
INSERT INTO project_assignments (entry_id, task_id, worker_id, is_verified) VALUES (2, 2, 101, TRUE);
INSERT INTO project_assignments (entry_id, task_id, worker_id, is_verified) VALUES (3, 3, 102, FALSE);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(15);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_members ADD COLUMN security_clearance_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN status_report TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(6, 2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN role_start_date DATE;
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 4);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_milestones ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN session_id VARCHAR(64);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_milestones ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE users ADD COLUMN security_question_answer VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(5);
ALTER TABLE users ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN machine_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN zone_id INTEGER;
ALTER TABLE users ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER;
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN password_history_count INTEGER;
ALTER TABLE project_milestones ADD COLUMN notes_archive TEXT;
ALTER TABLE project_tasks ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN system_log_id BIGINT;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN maintenance_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN final_report_attached BOOLEAN;
ALTER TABLE projects ADD COLUMN migration_script_id INTEGER;
ALTER TABLE departments ADD COLUMN network_segment VARCHAR(20);
ALTER TABLE users ADD COLUMN employee_status VARCHAR(20)