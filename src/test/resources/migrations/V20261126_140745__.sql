DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INTEGER,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_effort_hours INTEGER,
    complexity_level INTEGER,
    category VARCHAR(50),
    last_modified_by VARCHAR(100),
    notes TEXT,
    milestone_id INTEGER,
    sequence_order INTEGER,
    tags TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (dept_id, dept_name, manager_id, budget, location_code) VALUES (1, 'Engineering', 101, 500000.00, 'NYC');
INSERT INTO departments (dept_id, dept_name, manager_id, budget, location_code) VALUES (2, 'Marketing', 102, 250000.00, 'SFO');
INSERT INTO departments (dept_id, dept_name, manager_id, budget, location_code) VALUES (3, 'Sales', 103, 300000.00, 'LON');
INSERT INTO departments (dept_id, dept_name, manager_id, budget, location_code) VALUES (4, 'HR', 104, 150000.00, 'TOK');
INSERT INTO departments (dept_id, dept_name, manager_id, budget, location_code) VALUES (5, 'Legal', 105, 200000.00, 'BER');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2019-03-22', 88000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2021-06-10', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana.p@corp.com', '2018-11-05', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (105, 'Edward', 'Norton', 'ed.n@corp.com', '2022-02-14', 85000.00);

INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, budget_allocated, status, priority) VALUES (1, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 100000.00, 'Active', 1);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, budget_allocated, status, priority) VALUES (2, 'Web Portal Update', 1, '2023-06-01', '2024-06-01', 50000.00, 'Planned', 2);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, budget_allocated, status, priority) VALUES (3, 'Brand Refresh', 2, '2023-09-01', '2023-12-01', 75000.00, 'Active', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cycle_time INTEGER;
ALTER TABLE project_tasks ADD COLUMN lead_time INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN platform VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN operating_system VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN browser VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN device_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN localization_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_reproducible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN watchers_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN votes_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN lock_reason VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN lock_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN replication_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_retry_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN next_retry_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN history_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN alert_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_close_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN root_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN remaining_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN total_logged_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN billing_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN contract_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN po_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sla_expiry_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN breach_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN escalation_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN incident_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cause_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN closure_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN satisfaction_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN user_feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN follow_up_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN follow_up_assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sales_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN product_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN industry_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN security_clearance_required VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN auditor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN build_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20)