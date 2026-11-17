DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    role_type TEXT,
    salary_level INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(6, 2),
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_logged NUMERIC(6, 2) DEFAULT 0,
    PRIMARY KEY (task_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role_type, salary_level) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 'Manager', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role_type, salary_level) 
VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 'Developer', 3);
INSERT INTO projects (owner_id, title, description, start_date, status) 
VALUES (1, 'Alpha Project', 'Core infrastructure migration', '2023-01-01', 'active');
INSERT INTO tasks (project_id, title, priority, estimated_hours, details) 
VALUES (1, 'Setup DB', 1, 40.0, 'Setup production database clusters');
INSERT INTO task_assignments (task_id, employee_id, hours_logged) VALUES (1, 2, 5.5);
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN office_location TEXT;
ALTER TABLE employees ADD COLUMN certification_status TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN social_security_number_hash TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_mail_code TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name TEXT;
ALTER TABLE departments ADD COLUMN operational_cost_center TEXT;
ALTER TABLE departments ADD COLUMN primary_location TEXT;
ALTER TABLE project_members ADD COLUMN contribution_ratio NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN vacation_notice_period_days INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN authorized_for_overtime BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_work_permitted BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN mentorship_assigned_id INTEGER;
ALTER TABLE project_members ADD COLUMN language_preference TEXT;
ALTER TABLE project_members ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN encryption_key_id TEXT;
ALTER TABLE tasks ADD COLUMN linked_document_url TEXT;
ALTER TABLE tasks ADD COLUMN automated_test_status TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment TEXT;
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_override_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN compliance_tag TEXT;
ALTER TABLE tasks ADD COLUMN feature_flag_id TEXT;
ALTER TABLE tasks ADD COLUMN tracking_code_identifier TEXT;
ALTER TABLE tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE tasks ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE tasks ADD COLUMN business_unit_id INTEGER;
ALTER TABLE tasks ADD COLUMN incident_priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN related_project_id_secondary INTEGER;
ALTER TABLE tasks ADD COLUMN client_facing_status TEXT;
ALTER TABLE tasks ADD COLUMN customer_segment_id INTEGER;
ALTER TABLE tasks ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE tasks ADD COLUMN revenue_impact_category TEXT;
ALTER TABLE tasks ADD COLUMN cost_impact_category TEXT;
ALTER TABLE tasks ADD COLUMN sla_deadline_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN escalation_contact_email TEXT;
ALTER TABLE tasks ADD COLUMN project_manager_approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN stakeholder_notified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN data_classification_level INTEGER;
ALTER TABLE tasks ADD COLUMN access_scope_definition TEXT;
ALTER TABLE tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN data_sovereignty_region TEXT;
ALTER TABLE tasks ADD COLUMN disaster_recovery_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_logging_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN debugging_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN hotfix_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feature_category TEXT;
ALTER TABLE tasks ADD COLUMN architectural_layer TEXT;
ALTER TABLE tasks ADD COLUMN codebase_repository_url TEXT;
ALTER TABLE tasks ADD COLUMN build_pipeline_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_script_path TEXT;
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN api_specification_version TEXT;
ALTER TABLE tasks ADD COLUMN database_schema_version TEXT;
ALTER TABLE tasks ADD COLUMN cache_invalidation_strategy TEXT;
ALTER TABLE tasks ADD COLUMN dependency_management_method TEXT;
ALTER TABLE tasks ADD COLUMN error_handling_policy TEXT;
ALTER TABLE tasks ADD COLUMN unit_test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN integration_test_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN performance_benchmark_score NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN load_testing_status TEXT;
ALTER TABLE tasks ADD COLUMN security_scan_result_status TEXT;
ALTER TABLE tasks ADD COLUMN penetration_test_last_date DATE;
ALTER TABLE tasks ADD COLUMN accessibility_compliance_standard TEXT;
ALTER TABLE tasks ADD COLUMN internationalization_support BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN localization_data_source TEXT;
ALTER TABLE tasks ADD COLUMN user_interface_framework_type TEXT;
ALTER TABLE tasks ADD COLUMN backend_language_version TEXT;
ALTER TABLE tasks ADD COLUMN middle_tier_service_id INTEGER;
ALTER TABLE tasks ADD COLUMN external_api_dependency_list TEXT;
ALTER TABLE tasks ADD COLUMN database_connection_pool_size INTEGER;
ALTER TABLE tasks ADD COLUMN session_timeout_duration_seconds INTEGER;
ALTER TABLE tasks ADD COLUMN logging_verbosity_level TEXT;
ALTER TABLE tasks ADD COLUMN monitoring_metric_identifier TEXT;
ALTER TABLE tasks ADD COLUMN alert_threshold_value NUMERIC(10, 2)