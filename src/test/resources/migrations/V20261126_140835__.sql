DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 78000.00, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@example.com', 2, '2019-11-10', 72000.00, TRUE);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-06-01', '2023-12-01', 103, 2);

INSERT INTO project_members VALUES (1, 1001, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_members VALUES (2, 1001, 102, 'Backend Developer', '2023-01-10');
INSERT INTO project_members VALUES (3, 1002, 103, 'Lead Designer', '2023-06-01');

INSERT INTO project_tasks VALUES (5001, 1001, 'Set up AWS environment', 102, '2023-02-15', TRUE, 40);
INSERT INTO project_tasks VALUES (5002, 1001, 'Database migration script', 102, '2023-03-01', FALSE, 80);
INSERT INTO project_tasks VALUES (5003, 1002, 'Create mood board', 103, '2023-06-15', TRUE, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET budget_cap = 100000.00 WHERE project_id = 1001;
UPDATE projects SET budget_cap = 50000.00 WHERE project_id = 1002;

UPDATE project_tasks SET priority_score = 10 WHERE task_id = 5001;
UPDATE project_tasks SET priority_score = 9 WHERE task_id = 5002;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 5003;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_alias VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN director_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN stage_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_log TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_members ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN main_contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN escalation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_members ADD COLUMN shadow_member_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_system_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verified_by_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE project_members ADD COLUMN remote_status_active BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_members ADD COLUMN resource_group_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN external_site_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN vacation_overlap_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_ledger_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_clearance_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_connection_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workspace_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_members ADD COLUMN device_id_assigned VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_execution_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_assurance_protocol VARCHAR(100);
ALTER TABLE project_members ADD COLUMN badge_access_level INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE departments ADD COLUMN elevator_access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN secondary_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN next_of_kin_name VARCHAR(100)