DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(18, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE
);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 68000.00);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Cloud Migration', '2023-01-10', 1, 'in_progress');
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Brand Refresh', '2023-02-15', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Database Setup', 'Setup Postgres cluster', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Schema Migration', 'Convert legacy data', 2, '2023-03-15');

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 5;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 40;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE departments ADD COLUMN tax_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN safety_rating INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN fitness_for_duty_date DATE;
ALTER TABLE departments ADD COLUMN sustainability_score INT;
ALTER TABLE project_tasks ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT DEFAULT 20;
ALTER TABLE departments ADD COLUMN compliance_officer_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE employees ADD COLUMN work_anniversary_date DATE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_request_id INT;
ALTER TABLE projects ADD COLUMN strategic_importance INT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE departments ADD COLUMN audit_cycle_months INT;
ALTER TABLE project_tasks ADD COLUMN review_cycle_days INT;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN internal_id_uuid UUID;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_json_data TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INT;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN entry_date DATE;
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list_id INT;
ALTER TABLE employees ADD COLUMN biometric_id_hash TEXT;
ALTER TABLE departments ADD COLUMN energy_consumption_kwh NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN time_spent_summary_text TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_meeting_date DATE;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN impact_assessment_id INT;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automated_test_result_text TEXT;
ALTER TABLE projects ADD COLUMN priority_sequence_number INT;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_virtual_team BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_sequence INT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record_id INT;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INT;