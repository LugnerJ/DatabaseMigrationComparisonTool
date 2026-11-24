DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE,
    capacity_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'LAX-02', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 'Developer');

INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('Alpha System', '2023-01-01', 100000.00, 1);
INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('Beta Platform', '2023-02-15', 75000.00, 1);

INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 2, 'Build API modules', 40);
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 2, 'Write unit tests', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN seniority_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_notes TEXT;
ALTER TABLE employees ADD COLUMN home_office_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE tasks ADD COLUMN testing_cycle_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_accrual_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN notification_group_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN system_role_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_contract_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_priority_score INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE projects ADD COLUMN audit_required_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN access_restricted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN data_classification_level INTEGER;
ALTER TABLE departments ADD COLUMN building_code_id VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completion_confirmation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE projects ADD COLUMN external_partner_id INTEGER;
ALTER TABLE departments ADD COLUMN environmental_rating_id INTEGER;
ALTER TABLE tasks ADD COLUMN escalation_path_id INTEGER;
ALTER TABLE employees ADD COLUMN training_certifications_list TEXT;
ALTER TABLE projects ADD COLUMN sla_agreement_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN power_consumption_unit_id INTEGER;
ALTER TABLE tasks ADD COLUMN subtask_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN office_access_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN inventory_code_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reassign_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN blood_type_info VARCHAR(5);
ALTER TABLE projects ADD COLUMN automated_testing_enabled_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN service_level_agreement_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN hardware_requirement_id INTEGER;
ALTER TABLE employees ADD COLUMN uniform_size_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_frequency_target VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parallel_task_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN feature_flag_config_data TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE tasks ADD COLUMN data_integrity_check_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN downtime_tolerance_level INTEGER;
ALTER TABLE departments ADD COLUMN administrative_unit_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resource_reservation_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_notify_list TEXT;
ALTER TABLE projects ADD COLUMN scalability_limit_metric INTEGER;
ALTER TABLE departments ADD COLUMN network_subnet_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_loop_enabled_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN dietary_restrictions_info VARCHAR(255)