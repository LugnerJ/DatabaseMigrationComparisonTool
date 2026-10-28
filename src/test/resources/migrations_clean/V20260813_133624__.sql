DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(500),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT, INSERT ON tasks TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, NOW());
INSERT INTO departments VALUES (2, 'HR', 'Building B', 'HR-001', TRUE, NOW());

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 85000.00, 'Active');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-05-15', 92000.00, 'Active');
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@example.com', '2019-11-20', 70000.00, 'Active');

INSERT INTO projects VALUES (10, 'Migration Project', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (11, 'Cloud Sync', '2023-02-01', '2023-08-30', 2, 1);

INSERT INTO tasks VALUES (1001, 10, 101, 'Setup DB', '2023-03-01', FALSE);
INSERT INTO tasks VALUES (1002, 10, 102, 'Write Queries', '2023-04-01', FALSE);
INSERT INTO tasks VALUES (1003, 11, 101, 'Configure AWS', '2023-05-01', FALSE);

INSERT INTO task_comments VALUES (1, 1001, 102, 'Looks good', NOW());
INSERT INTO task_comments VALUES (2, 1002, 101, 'In progress', NOW());

INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead Developer');
INSERT INTO project_assignments VALUES (2, 10, 102, 'Senior Analyst');
INSERT INTO project_assignments VALUES (3, 11, 101, 'Cloud Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE employees ADD COLUMN passport_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN web_link TEXT;
ALTER TABLE departments ADD COLUMN mail_station VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN climate_control BOOLEAN;
ALTER TABLE employees ADD COLUMN vehicle_reg VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(255);
ALTER TABLE departments ADD COLUMN elevator_access BOOLEAN;
ALTER TABLE departments ADD COLUMN building_gate_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE departments ADD COLUMN janitor_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_provider VARCHAR(255);
ALTER TABLE tasks ADD COLUMN testing_phase BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN integration_key VARCHAR(255);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level_required INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_deployment BOOLEAN;
ALTER TABLE tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE departments ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE departments ADD COLUMN cafeteria_access BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE tasks ADD COLUMN legacy_system_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN developer_notes TEXT;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE projects ADD COLUMN iso_compliance_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN backup_generator BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE tasks ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN account_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN lobby_access_time VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_lot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_total INTERVAL;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN board_approval_date DATE;
ALTER TABLE departments ADD COLUMN primary_it_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE employees ADD COLUMN sabbatical_end_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE tasks ADD COLUMN incident_priority VARCHAR(20);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN mail_drop_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN key_card_required BOOLEAN;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE tasks ADD COLUMN timeout_limit_seconds INTEGER;
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE projects ADD COLUMN decommission_date DATE;
ALTER TABLE departments ADD COLUMN office_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN safety_officer_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_ratio NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN operating_margin NUMERIC(5,2);