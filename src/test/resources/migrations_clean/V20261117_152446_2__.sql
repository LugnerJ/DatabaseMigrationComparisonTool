DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-01', TRUE, 90000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-05-15', TRUE, 85000, 'Senior Dev');
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO tasks VALUES (1001, 501, 'Setup VPC', 'Configure network layers', 1, '2023-02-01 10:00:00');
INSERT INTO tasks VALUES (1002, 501, 'DB Setup', 'Initialize PostgreSQL', 1, '2023-02-15 12:00:00');
INSERT INTO task_comments VALUES (1, 1001, 101, 'Initial setup complete');
INSERT INTO project_assignments VALUES (9001, 1001, 101, 40, '2023-01-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN ssn_hash TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completed_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN yearly_bonus_target NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN daily_standup_attended BOOLEAN;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN original_author_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN kpi_impact_score INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_role_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE task_comments ADD COLUMN thread_parent_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_variance NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN external_contributor BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_gates_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE projects ADD COLUMN risk_level_score INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_log TEXT;
ALTER TABLE projects ADD COLUMN total_value_estimated NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN working_hours_weekly INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN note_attachment_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_file_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mentioned_users INTEGER[];
ALTER TABLE projects ADD COLUMN final_report_link TEXT;
ALTER TABLE tasks ADD COLUMN issue_reference_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN description_formatted TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;