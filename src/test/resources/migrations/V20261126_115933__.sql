DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(20),
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    description TEXT,
    owner_id INTEGER REFERENCES employees(emp_id),
    phase VARCHAR(20),
    risk_score INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    hours_per_week INTEGER DEFAULT 40,
    is_lead BOOLEAN DEFAULT FALSE,
    special_notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    category VARCHAR(50),
    complexity_level VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    priority_flag VARCHAR(10),
    revision_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    approval_status VARCHAR(20),
    approver_id INTEGER REFERENCES employees(emp_id),
    notes TEXT,
    system_log TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE projects ADD COLUMN compliance_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_dependency VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deployment_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN task_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_variance INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN internal_tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tool_used VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_entry_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN performance_metric_baseline INTEGER;
ALTER TABLE project_tasks ADD COLUMN performance_metric_current INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_vulnerability_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN client_interaction_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN regulatory_mandate_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_assessment_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN contingency_plan_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN communication_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN file_attachment_link TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN training_material_link TEXT;
ALTER TABLE project_tasks ADD COLUMN expert_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sign_off_date DATE;
ALTER TABLE project_tasks ADD COLUMN sign_off_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN final_version_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archive_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retention_policy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN data_encryption_applied BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cross_functional_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN remote_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN vpn_requirement_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN security_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN firewall_rule_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dev_environment_ready BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN staging_environment_ready BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN production_ready_date DATE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_created BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sla_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN license_key_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN billing_cycle_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cluster_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN node_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN datacenter_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ip_address_range VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dns_entry_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN load_balancer_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_scaling_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN health_check_path VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN monitor_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN alert_threshold_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN notification_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN incident_response_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN knowledge_base_article_url TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_loop_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN change_request_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN change_management_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_justification TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_interest_rate INTEGER;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN maintenance_required BOOLEAN DEFAULT TRUE