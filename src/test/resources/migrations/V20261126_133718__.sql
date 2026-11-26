DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200),
    owner_id INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (owner_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER,
    emp_id INTEGER,
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (proj_id) REFERENCES projects(proj_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER,
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (proj_id) REFERENCES projects(proj_id)
);

CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user_01;

GRANT SELECT ON departments TO dev_user_02;
GRANT SELECT ON employees TO dev_user_02;
GRANT SELECT ON projects TO dev_user_02;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 101, 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 102, 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Sales', 103, 300000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'Human Resources', 104, 150000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'Operations', 105, 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1001, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1002, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1003, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1004, 'Diana', 'Prince', 'diana@company.com', 3, '2022-02-01', 80000);

INSERT INTO projects (proj_id, proj_name, owner_id, start_date, status) VALUES (500, 'Cloud Migration', 1001, '2023-01-01', 'Active');
INSERT INTO projects (proj_id, proj_name, owner_id, start_date, status) VALUES (501, 'Mobile App Launch', 1003, '2023-05-15', 'Planned');

INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, estimated_hours) VALUES (9001, 500, 'Setup staging environment', 1, 40);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, estimated_hours) VALUES (9002, 500, 'Migrate database schemas', 1, 80);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, estimated_hours) VALUES (9003, 500, 'Verify data integrity', 2, 20);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, estimated_hours) VALUES (9004, 501, 'Design UI mockups', 3, 30);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority_level, estimated_hours) VALUES (9005, 501, 'Define API endpoints', 2, 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(3, 1);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN q1_goal TEXT;
ALTER TABLE projects ADD COLUMN q2_goal TEXT;
ALTER TABLE projects ADD COLUMN q3_goal TEXT;
ALTER TABLE projects ADD COLUMN q4_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_link TEXT;
ALTER TABLE project_tasks ADD COLUMN color_tag VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN time_logged_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN remaining_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_history TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN auto_test_covered BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN bug_report_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN pair_programmer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN customer_priority INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN regulatory_requirement BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN license_key_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN hardware_id_needed INTEGER;
ALTER TABLE project_tasks ADD COLUMN soft_launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN public_launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN build_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_invalidation_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN database_schema_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN memory_limit_mb INTEGER;
ALTER TABLE project_tasks ADD COLUMN cpu_limit_cores INTEGER;
ALTER TABLE project_tasks ADD COLUMN disk_io_priority INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN geo_region VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN traffic_load_expected INTEGER;
ALTER TABLE project_tasks ADD COLUMN latency_sla_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN uptime_requirement_percent NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_start_utc TIME;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_end_utc TIME;
ALTER TABLE project_tasks ADD COLUMN alert_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN slack_alert_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN email_alert_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sms_alert_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN support_level_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN critical_fix_path VARCHAR(50)