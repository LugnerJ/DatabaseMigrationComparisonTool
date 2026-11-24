DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    progress_percentage INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_role VARCHAR(100),
    hours_allocated INTEGER,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 65000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 70000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 90000.00);

INSERT INTO projects (name, department_id, status, priority) VALUES ('Cloud Migration', 1, 'in-progress', 1);
INSERT INTO projects (name, department_id, status, priority) VALUES ('Q3 Campaign', 2, 'planning', 2);
INSERT INTO projects (name, department_id, status, priority) VALUES ('HR Portal', 3, 'completed', 3);

INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (1, 'Database Setup', 1, 100);
INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (1, 'API Integration', 2, 50);
INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (2, 'Social Media Blast', 3, 10);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Infrastructure is ready.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Work is progressing well.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Delayed due to content approval.');

ALTER TABLE employees ADD COLUMN rank_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN hire_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN direct_report_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN external_site_url TEXT;
ALTER TABLE tasks ADD COLUMN log_level_required VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN error_threshold_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN validation_rules_json TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN data_privacy_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN management_team_size INTEGER;
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE tasks ADD COLUMN rollback_procedure_description TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_roi_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN cache_invalidation_strategy VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_balance INTEGER;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE tasks ADD COLUMN notification_channel VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE departments ADD COLUMN project_capacity_limit INTEGER;
ALTER TABLE tasks ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_routing_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN cleanup_policy_days INTEGER;
ALTER TABLE employees ADD COLUMN access_token_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_charter_document_url TEXT;
ALTER TABLE departments ADD COLUMN local_currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN parallel_execution_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN login_attempts_count INTEGER;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count_max INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE departments ADD COLUMN waste_disposal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN latency_tolerance_ms INTEGER;
ALTER TABLE employees ADD COLUMN biometric_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN development_lifecycle_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_maintenance_cycle_days INTEGER;
ALTER TABLE tasks ADD COLUMN circuit_breaker_state VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_rights_mask INTEGER;
ALTER TABLE projects ADD COLUMN feature_flag_list TEXT;
ALTER TABLE departments ADD COLUMN emergency_exit_point VARCHAR(50);
ALTER TABLE tasks ADD COLUMN workload_balancer_priority INTEGER;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_audit_date DATE;
ALTER TABLE departments ADD COLUMN energy_efficiency_score NUMERIC(4, 2);
ALTER TABLE tasks ADD COLUMN execution_environment_tag VARCHAR(50)