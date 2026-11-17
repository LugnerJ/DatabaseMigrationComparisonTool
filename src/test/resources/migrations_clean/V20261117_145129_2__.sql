DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) NOT NULL,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20) DEFAULT 'medium'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 75000);

INSERT INTO projects (name, start_date, manager_id, priority) VALUES ('Cloud Migration', '2023-06-01', 1, 1);
INSERT INTO projects (name, start_date, manager_id, priority) VALUES ('Security Audit', '2023-08-15', 2, 2);

INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Setup VPC', 2, 'in-progress', 40);
INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Migrate DB', 2, 'pending', 80);
INSERT INTO tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (2, 'Access Review', 1, 'pending', 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'VPC configuration started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Please ensure security groups are restricted.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 1, 'Project Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by_system BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN completion_verification_user VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN signature_data TEXT;
ALTER TABLE employees ADD COLUMN certifications_list TEXT[];
ALTER TABLE projects ADD COLUMN archived_date DATE;
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN performance_rating DECIMAL(3, 2);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN automated_test_results TEXT;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_analysis VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT[];
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN corporate_structure_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_hold_active BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN log_level_setting VARCHAR(10);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN sabbatical_start DATE;
ALTER TABLE projects ADD COLUMN fiscal_year_alignment INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metrics_json TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_file_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN cloud_resource_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN keyboard_layout_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_representative_id INTEGER;
ALTER TABLE tasks ADD COLUMN batch_processing_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_index INTEGER;
ALTER TABLE tasks ADD COLUMN unit_test_coverage_percent DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN fiscal_quarter_start VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN build_version_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN archived_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN export_control_category VARCHAR(20);
ALTER TABLE tasks ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_usage_metric VARCHAR(20);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN rollback_procedure_notes TEXT;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN user_acceptance_testing_date DATE;
ALTER TABLE tasks ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN flag_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN branding_template_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN concurrent_execution_limit INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;