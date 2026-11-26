DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments VALUES (3, 'Sales', 'UK-LON');
INSERT INTO departments VALUES (4, 'HR', 'DE-BER');
INSERT INTO departments VALUES (5, 'Legal', 'FR-PAR');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'asmith@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bjones@example.com', '2019-03-22', 72000, 2);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'cbrown@example.com', '2021-06-10', 65000, 3);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'dprince@example.com', '2018-11-05', 95000, 1);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'enorton@example.com', '2022-02-28', 78000, 4);

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000, 'ACTIVE');
INSERT INTO projects VALUES (5002, 'Mobile App Launch', '2023-05-01', '2024-05-01', 250000, 'PLANNED');
INSERT INTO projects VALUES (5003, 'Global Sales Audit', '2023-08-15', '2023-10-15', 50000, 'COMPLETED');

INSERT INTO tasks VALUES (9001, 5001, 'Database Schema Design', 'Design the new schema for migration', 1, 40);
INSERT INTO tasks VALUES (9002, 5001, 'Data Migration Scripting', 'Write ETL scripts for data movement', 1, 80);
INSERT INTO tasks VALUES (9003, 5002, 'UX Prototype', 'Develop wireframes for the application', 2, 60);
INSERT INTO tasks VALUES (9004, 5002, 'API Integration', 'Connect mobile app with backend services', 1, 120);
INSERT INTO tasks VALUES (9005, 5003, 'Quarterly Audit Report', 'Compile all regional reports', 3, 20);

INSERT INTO project_assignments VALUES (1, 101, 5001, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments VALUES (2, 104, 5001, 'Database Admin', '2023-01-05');
INSERT INTO project_assignments VALUES (3, 102, 5002, 'Marketing Lead', '2023-05-10');
INSERT INTO project_assignments VALUES (4, 103, 5003, 'Auditor', '2023-08-20');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_center_code INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments RENAME TO dept_registry;
ALTER TABLE dept_registry RENAME TO departments;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_head VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_dept INTEGER REFERENCES departments(dept_id);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN bug_id_link VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(64);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN quality_control_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN medical_clearance_status BOOLEAN;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(200);
ALTER TABLE tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_shift_date DATE;
ALTER TABLE employees ADD COLUMN training_completion_status BOOLEAN;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cafeteria_access_code INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_migration_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN peer_review_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN reception_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN encryption_protocol VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE employees ADD COLUMN total_service_years NUMERIC(4, 1);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE employees ADD COLUMN current_shift_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN ventilation_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_engineer_id INTEGER REFERENCES employees(emp_id)