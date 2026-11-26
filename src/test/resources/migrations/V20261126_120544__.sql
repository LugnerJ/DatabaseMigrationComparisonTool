DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline DATE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    complexity_level INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    severity_level VARCHAR(20),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON tasks TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, INSERT ON task_assignments TO junior_developer;
GRANT SELECT, INSERT ON project_logs TO junior_developer;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'active');

INSERT INTO projects (owner_id, name, priority, description) VALUES (1, 'Cloud Migration', 1, 'Move infrastructure to cloud');
INSERT INTO projects (owner_id, name, priority, description) VALUES (1, 'Database Refactor', 2, 'Optimize postgres schemas');

INSERT INTO tasks (project_id, title, estimated_hours, complexity_level) VALUES (1, 'Setup VPC', 20, 3);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_level) VALUES (1, 'Configure Load Balancer', 15, 4);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_level) VALUES (2, 'Index Optimization', 10, 5);

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Project initialized', 'INFO');
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Schema deployed', 'INFO');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN comment_text TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN director_name VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN user_responsible VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN dependency_graph_path TEXT;
ALTER TABLE project_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT[];
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE tasks ADD COLUMN auto_retry_limit INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(30);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_logs ADD COLUMN server_node_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_logs ADD COLUMN error_code INTEGER;
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE tasks ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE project_logs ADD COLUMN duration_ms BIGINT;
ALTER TABLE projects ADD COLUMN total_man_hours_planned NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3,2);
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_logs ADD COLUMN trace_id TEXT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE tasks ADD COLUMN slack_channel_link TEXT;
ALTER TABLE departments ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN event_metadata_json TEXT;
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set_csv TEXT;
ALTER TABLE tasks ADD COLUMN blocking_task_ids INTEGER[];
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_logs ADD COLUMN session_id TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE tasks ADD COLUMN kpi_metric_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN application_version VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule_interval INTERVAL;
ALTER TABLE project_logs ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_logs ADD COLUMN client_agent_string TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN employment_contract_id TEXT;
ALTER TABLE tasks ADD COLUMN priority_weighting NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN database_transaction_id TEXT;
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_token_id TEXT;
ALTER TABLE tasks ADD COLUMN estimated_cost_usd NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN business_unit_identifier VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN alert_triggered_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_score_aggregate NUMERIC(4,2);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE project_logs ADD COLUMN latency_bucket_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN research_phase_active BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE tasks ADD COLUMN parent_project_phase_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE project_logs ADD COLUMN execution_engine VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_privacy_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN retry_policy_config_json TEXT;
ALTER TABLE departments ADD COLUMN contact_phone_number VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN host_environment_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN auto_assign_group_id INTEGER;
ALTER TABLE departments ADD COLUMN department_visibility_level VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN data_scrubbed_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_rules_version VARCHAR(20);