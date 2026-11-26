DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    owner_id INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    deadline DATE,
    assigned_to INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 75000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 82000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-02-10', 68000.00, 'ENG');

INSERT INTO company_departments (dept_name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000.00, 1);
INSERT INTO company_departments (dept_name, location, budget, manager_id) VALUES ('Marketing', 'Building B', 300000.00, 2);

INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, owner_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 100000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, owner_id) VALUES ('Cloud Infrastructure', '2023-06-01', '2024-06-01', 2, 250000.00, 1);

INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 500);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (1, 3, 'Developer', 800);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Project Coordinator', 300);

INSERT INTO project_tasks (project_id, task_name, description, status, deadline, assigned_to) VALUES (1, 'Initial Schema Design', 'Design the tables for the migration', 'COMPLETED', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline, assigned_to) VALUES (1, 'Data Mapping', 'Map legacy fields to new structure', 'IN PROGRESS', '2023-03-01', 3);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline, assigned_to) VALUES (2, 'Setup VPC', 'Configure Virtual Private Cloud', 'PLANNED', '2023-07-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline, assigned_to) VALUES (2, 'Install K8s', 'Install Kubernetes cluster', 'PLANNED', '2023-08-01', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN created_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN impact_analysis TEXT;
ALTER TABLE projects ADD COLUMN meeting_cadence VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN secondary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN devops_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN product_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN support_hours_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_diagram_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_assessment_date DATE;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN subscription_end_date DATE;
ALTER TABLE projects ADD COLUMN auto_renewal_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN auditor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_score INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN customer_satisfaction_rating NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_slogan VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN public_launch_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE projects ADD COLUMN reason_for_archival TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN load_balancer_config TEXT;
ALTER TABLE projects ADD COLUMN firewall_rule_set TEXT;
ALTER TABLE projects ADD COLUMN access_control_policy TEXT;
ALTER TABLE projects ADD COLUMN data_retention_policy_days INTEGER;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN incident_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN alert_threshold_percentage INTEGER;
ALTER TABLE projects ADD COLUMN monitoring_tool_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN log_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN feature_flag_config TEXT;
ALTER TABLE projects ADD COLUMN experimental_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN beta_testers_list TEXT;
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN;
ALTER TABLE projects ADD COLUMN post_mortem_report_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN kpi_goal_description TEXT;
ALTER TABLE projects ADD COLUMN growth_projection_rate NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50)