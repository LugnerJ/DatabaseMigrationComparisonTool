DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    street_address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    timezone VARCHAR(50),
    building_capacity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(10),
    location_id INTEGER REFERENCES office_locations(location_id),
    job_title VARCHAR(100),
    manager_id INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE,
    birth_date DATE,
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_employee_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(18, 2),
    foundation_year INTEGER,
    operating_region VARCHAR(50),
    is_internal BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(18, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(100),
    assigned_date DATE,
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    severity_level VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE ROLE admin_role;
CREATE ROLE developer_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON departments, projects, employees TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE office_locations ADD COLUMN has_parking_lot BOOLEAN DEFAULT TRUE;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN DEFAULT TRUE;
ALTER TABLE office_locations ADD COLUMN is_leased BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN lease_expiration_date DATE;
ALTER TABLE office_locations ADD COLUMN last_renovation_year INTEGER;
ALTER TABLE office_locations ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN office_location_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_outsourced BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN quarterly_bonus_pool NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN testing_environment_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN kanban_column_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN row_color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_externally_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN access_control_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_buffer INTEGER;
ALTER TABLE project_tasks ADD COLUMN projected_cost_impact NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN external_reference_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN final_qc_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qc_technician_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qc_feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_feedback_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN build_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN recovery_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN replacement_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments_thread_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN modification_log_json TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_metadata_map TEXT;
ALTER TABLE project_tasks ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_time_of_day TIME;
ALTER TABLE project_tasks ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN calendar_event_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_sprint_goal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN velocity_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN confidence_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20)