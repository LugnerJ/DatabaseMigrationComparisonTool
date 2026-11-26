DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50),
    due_date DATE
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Alpha', 'Core infrastructure migration', 1, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status) VALUES (1, 'Database setup', 20, 'Completed');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status) VALUES (1, 'API integration', 40, 'In Progress');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO service_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certification_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN tax_bracket_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating_score INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_website_url TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN q1_goal_description TEXT;
ALTER TABLE projects ADD COLUMN q2_goal_description TEXT;
ALTER TABLE projects ADD COLUMN q3_goal_description TEXT;
ALTER TABLE projects ADD COLUMN q4_goal_description TEXT;
ALTER TABLE projects ADD COLUMN client_representative_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_region_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_contract_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start_time TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end_time TIME;
ALTER TABLE projects ADD COLUMN dev_environment_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN prod_environment_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN disaster_recovery_site_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN encrypted_storage_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN firewall_policy_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN logging_service_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN automated_deployment_pipeline_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN definition_of_done_check_list TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN architectural_impact_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN database_schema_change_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN performance_impact_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN testing_framework_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN build_environment_config_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hotfix_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_description TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason_text TEXT;
ALTER TABLE project_tasks ADD COLUMN release_version_tag VARCHAR(50);