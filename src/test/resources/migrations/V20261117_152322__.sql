DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS read_only_role;
DROP ROLE IF EXISTS app_user_01;
DROP ROLE IF EXISTS app_user_02;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE read_only_role;

CREATE USER app_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO read_only_role;
GRANT SELECT ON employees TO read_only_role;
GRANT SELECT ON projects TO read_only_role;
GRANT SELECT ON project_milestones TO read_only_role;
GRANT SELECT ON project_tasks TO read_only_role;
GRANT SELECT ON project_assignments TO read_only_role;

GRANT SELECT, INSERT, UPDATE ON projects TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO analyst_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

GRANT read_only_role TO app_user_01;
GRANT analyst_role TO app_user_02;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 98000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 2, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 3, 70000);

INSERT INTO projects (project_id, project_name, budget, status) VALUES (5001, 'Migration V1', 500000, 'ONGOING');
INSERT INTO projects (project_id, project_name, budget, status) VALUES (5002, 'Cloud Expansion', 750000, 'PLANNING');
INSERT INTO projects (project_id, project_name, budget, status) VALUES (5003, 'Security Audit', 200000, 'COMPLETED');

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, deadline) VALUES (9001, 5001, 'Phase 1 Core', '2024-06-01');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, deadline) VALUES (9002, 5001, 'Phase 2 UI', '2024-09-01');

INSERT INTO project_tasks (task_id, milestone_id, task_description, priority) VALUES (8001, 9001, 'Setup DB', 1);
INSERT INTO project_tasks (task_id, milestone_id, task_description, priority) VALUES (8002, 9001, 'Setup API', 1);
INSERT INTO project_tasks (task_id, milestone_id, task_description, priority) VALUES (8003, 9002, 'Develop Dashboard', 2);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (7001, 5001, 101, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (7002, 5001, 102, 'QA Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET DATA TYPE VARCHAR(255);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 'MEDIUM';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN creator_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_id SERIAL;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_milestones ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN external_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN sign_off_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN blocked_reason VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN objective_description TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN storage_limit_gb NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_milestones ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTERVAL;
ALTER TABLE project_milestones ADD COLUMN next_milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN archives_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_access_level INTEGER;
ALTER TABLE projects ADD COLUMN total_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE employees ADD COLUMN last_payroll_date DATE;
ALTER TABLE departments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN phase_number INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_billing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN completion_score NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_program_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN last_sync_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN access_grant_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_signature VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN default_view_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score NUMERIC(10,2);
ALTER TABLE project_milestones ADD COLUMN target_performance_metric VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_map_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_satisfaction_score NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN expected_completion_date DATE;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN time_off_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN internal_log_id SERIAL;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN remote_ip_restriction BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE projects ADD COLUMN template_version_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN resource_allocation_total NUMERIC(12,2)