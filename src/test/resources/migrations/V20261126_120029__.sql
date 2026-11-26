DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, 60000);

INSERT INTO projects (title, description, deadline, priority, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', '2024-12-31', 1, 1, 'In Progress');
INSERT INTO projects (title, description, deadline, priority, manager_id, status) VALUES ('Internal Portal', 'Redesign HR portal', '2025-06-30', 2, 2, 'Planning');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');

INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Database backup', 'Perform full backup', 1, '2024-11-01 10:00:00', FALSE, 4);
INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'IAM configuration', 'Setup roles', 2, '2024-11-05 17:00:00', FALSE, 12);
INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 'Draft Requirements', 'Collect HR feedback', 3, '2024-11-10 09:00:00', TRUE, 8);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN creator_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN total_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN visibility_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN client_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN migration_tool_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN hardware_req_spec TEXT;
ALTER TABLE project_tasks ADD COLUMN software_req_spec TEXT;
ALTER TABLE project_tasks ADD COLUMN data_security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN recovery_point_objective INTEGER;
ALTER TABLE project_tasks ADD COLUMN recovery_time_objective INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN monitoring_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN notification_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_key VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_deployment BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN testing_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_quality_gate VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deployment_window_end TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN capacity_planning_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sla_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tax_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN regional_regulatory_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN privacy_compliance_check BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN accessibility_compliant BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN usability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN language_support VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN hardware_uuid VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN firmware_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN network_zone_security_class VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN maintenance_window_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN peak_traffic_handling_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_scaling_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_sovereignty_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN service_catalog_item_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN operational_dashboard_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_priority_matrix_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_order_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN site_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN floor_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN zone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cabinet_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN rack_position VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN power_consumption_watts INTEGER;
ALTER TABLE project_tasks ADD COLUMN thermal_load_output INTEGER;
ALTER TABLE project_tasks ADD COLUMN connectivity_port_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN patch_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN encryption_at_rest_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN encryption_in_transit_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN key_rotation_interval_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN decommissioning_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN disposal_method VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN certificate_authority_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ssl_protocol_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cipher_suite_string VARCHAR(255)