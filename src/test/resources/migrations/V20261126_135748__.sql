DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, TRUE, 90);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, TRUE, 95);
INSERT INTO employees VALUES (103, 2, 'Robert', 'Brown', 'robert.brown@corp.com', '2019-11-05', 70000.00, TRUE, 80);
INSERT INTO tasks VALUES (1, 101, 'Fix Login Bug', 'Resolve authentication issues', 1, '2024-12-01 17:00:00', 'IN_PROGRESS');
INSERT INTO tasks VALUES (2, 102, 'Deploy Cluster', 'Setup K8s infrastructure', 2, '2024-12-15 17:00:00', 'PENDING');
INSERT INTO project_assignments VALUES (1, 101, 'Apollo', 40, '2024-01-01', '2024-06-01');
INSERT INTO project_assignments VALUES (2, 102, 'Apollo', 80, '2024-01-01', '2024-06-01');

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ADD COLUMN region VARCHAR(50) DEFAULT 'NORTH';
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE tasks ADD COLUMN requires_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE tasks ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN updated_by_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN strategic_importance INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN original_due_date DATE;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_expiration_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE tasks ADD COLUMN parent_project_id INTEGER REFERENCES project_assignments(assignment_id);
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE departments ADD COLUMN slack_channel_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN infrastructure_cost_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN skill_set_primary VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set_secondary VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN board_column_index INTEGER;
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN client_approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN emergency_exits_count INTEGER;
ALTER TABLE departments ADD COLUMN air_conditioning_zone_id VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN launch_date DATE;
ALTER TABLE project_assignments ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_maintenance_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_zone_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN client_facing_notes TEXT;
ALTER TABLE tasks ADD COLUMN internal_log_link TEXT;
ALTER TABLE project_assignments ADD COLUMN target_completion_quarter VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN post_mortem_document_url TEXT