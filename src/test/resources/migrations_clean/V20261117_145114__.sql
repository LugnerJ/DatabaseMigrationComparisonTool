DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    CONSTRAINT fk_proj_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_name VARCHAR(100),
    joined_at TIMESTAMP,
    CONSTRAINT fk_member_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_member_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
INSERT INTO departments VALUES (1, 'Engineering', 'US-NY', 500000.00, NOW(), NOW());
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA', 250000.00, NOW(), NOW());
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2022-07-10', 75000, TRUE);
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO project_members VALUES (1, 5001, 101, 'Lead Architect', NOW());
INSERT INTO project_members VALUES (2, 5001, 102, 'Developer', NOW());
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup Database', 101, '2023-02-01 17:00:00', TRUE, 40, 38);
INSERT INTO project_tasks VALUES (9002, 5001, 'API Design', 102, '2023-03-01 17:00:00', FALSE, 60, 20);
INSERT INTO project_tasks VALUES (9003, 5001, 'Frontend Integration', 102, '2023-04-01 17:00:00', FALSE, 80, 0);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments RENAME COLUMN location_code TO region_code;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN iteration_count INTEGER;
ALTER TABLE project_members ADD COLUMN department_assignment_date DATE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_office_address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN re_assigned_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN local_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN escalation_count INTEGER;
ALTER TABLE projects ADD COLUMN client_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN building_maintenance_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE projects ADD COLUMN team_capacity_requirement INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weighting NUMERIC(4,2);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_badge_number INTEGER;
ALTER TABLE projects ADD COLUMN release_candidate_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN manual_intervention_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN migration_strategy_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN final_approval_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_sla_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE projects ADD COLUMN project_board_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN related_ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_coverage_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_pipeline_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_external_task BOOLEAN;
ALTER TABLE projects ADD COLUMN project_alias VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_date DATE;
ALTER TABLE projects ADD COLUMN legacy_system_migration_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_pool_assignment VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_duration_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_meta_data TEXT;
ALTER TABLE projects ADD COLUMN executive_sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date DATE;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_path TEXT;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN internal_priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_status_update_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN project_scope_definition TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_state_id INTEGER;
ALTER TABLE projects ADD COLUMN is_private_project BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20)