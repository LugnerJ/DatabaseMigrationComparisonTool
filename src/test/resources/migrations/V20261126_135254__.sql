DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS application_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE organization_departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE
);
CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    years_of_experience INTEGER,
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    executed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application_logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    module_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
INSERT INTO organizations (name, tax_id) VALUES ('Global Tech Solutions', 'TAX-123456789');
INSERT INTO organization_departments (org_id, name, manager_name, budget) VALUES (1, 'Engineering', 'John Doe', 500000.00);
INSERT INTO employees (org_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@globaltech.com', '2022-01-15');
INSERT INTO employee_profiles (employee_id, bio, skills, years_of_experience, office_location) VALUES (1, 'Senior Software Engineer', ARRAY['Java', 'PostgreSQL', 'Python'], 8, 'New York');
INSERT INTO projects (name, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1);
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Database Setup', 'Initialize PostgreSQL clusters', 1, 'completed');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_CONNECTION_POOL', '50');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENVIRONMENT', 'PRODUCTION');
INSERT INTO audit_trails (action_type, table_name, record_id, executed_by) VALUES ('INSERT', 'organizations', 1, 'system_admin');
INSERT INTO application_logs (log_level, message, module_name) VALUES ('INFO', 'Migration completed successfully', 'db_init');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE organizations ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE application_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE organization_departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE organization_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE application_logs ADD COLUMN user_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE organization_departments ADD COLUMN establishment_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE organizations ADD COLUMN sector VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN is_encrypted BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_trails ADD COLUMN change_summary TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN profit_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE application_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER REFERENCES organizations(id);
ALTER TABLE employee_profiles ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN label VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN affected_rows INTEGER;
ALTER TABLE system_configurations ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN hr_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE system_configurations ADD COLUMN retry_policy_json VARCHAR(1000);
ALTER TABLE application_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_trails ADD COLUMN source_app VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE organization_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN last_deployment_version VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN transaction_id BIGINT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE employee_profiles ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE audit_trails ADD COLUMN device_id VARCHAR(100);
ALTER TABLE application_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_trails ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN lead_developer_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE application_logs ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES organization_departments(id);
ALTER TABLE projects ADD COLUMN financial_account_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN foundation_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE audit_trails ADD COLUMN comments TEXT;
ALTER TABLE system_configurations ADD COLUMN alert_threshold_value NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE application_logs ADD COLUMN environment_info VARCHAR(100);
ALTER TABLE organizations ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE audit_trails ADD COLUMN original_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE organization_departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE system_configurations ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE application_logs ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE organizations ADD COLUMN regional_office_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN module_ref VARCHAR(100)