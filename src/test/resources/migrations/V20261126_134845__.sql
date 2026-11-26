DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    security_clearance INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_manager_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER,
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    status_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags VARCHAR(255),
    created_by VARCHAR(100),
    version_number INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    weekly_commitment_hours INTEGER,
    start_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
INSERT INTO departments VALUES (1, 'Engineering', 'US-NY', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, NULL);
INSERT INTO departments VALUES (2, 'Design', 'US-CA', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, NULL);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000.00, '2020-01-15', 1, 'Lead Dev', FALSE, 5);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000.00, '2021-03-22', 1, 'Senior Dev', FALSE, 3);
INSERT INTO projects VALUES (5001, 'Migration Alpha', '2023-01-01', '2024-01-01', 1, 101, 1000, 'GlobalCorp', FALSE, 'ACTIVE');
INSERT INTO tasks VALUES (9001, 5001, 102, 'Setup database schema', '2023-02-01', FALSE, 8, 'db,sql', 'alice@company.com', 1);
INSERT INTO task_comments VALUES (1, 9001, 102, 'Initial commit of schemas', CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments VALUES (1, 5001, 102, 'Database Administrator', 40, '2023-01-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_days_to_complete INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sub_department_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN legacy_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_time_of_day TIME;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_id_hash VARCHAR(100);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_member_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN report_to_manager BOOLEAN;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_logic_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN availability_calendar_id INTEGER;
ALTER TABLE departments ADD COLUMN access_control_list_id INTEGER;
ALTER TABLE projects ADD COLUMN customer_satisfaction_target NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN disciplinary_record_id INTEGER;
ALTER TABLE tasks ADD COLUMN rollback_script_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_body_id INTEGER;
ALTER TABLE employees ADD COLUMN equipment_id_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_memory_usage_mb INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_sharing_agreement_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_lot_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_index_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN work_anniversary_date DATE;
ALTER TABLE tasks ADD COLUMN performance_benchmark_score INTEGER;
ALTER TABLE task_comments ADD COLUMN read_receipt_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN market_segment_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN training_completion_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN cross_functional_tag_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(3, 2)