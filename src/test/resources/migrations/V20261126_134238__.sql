DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS john_doe;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    estimated_hours INTEGER,
    completed_percentage INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER john_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT manager_role TO john_doe;

INSERT INTO departments VALUES (1, 'Engineering', 'NYC-01', 5000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'SF-02', 1200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'LON-03', 2500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'CHI-04', 3000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'HR', 'AUS-05', 800000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5, 'Full-time');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 4, 'Full-time');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 4, 'Full-time');
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', 3, '2022-06-12', 3, 'Contractor');
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', 4, '2023-01-20', 3, 'Full-time');

INSERT INTO projects VALUES (5001, 'PRJ-A', 'Cloud Migration', 'Migrate on-prem servers to AWS', '2024-01-01', '2024-12-31', 101, 1);
INSERT INTO projects VALUES (5002, 'PRJ-B', 'Redesign UI', 'Update main portal aesthetics', '2024-02-01', '2024-08-01', 103, 2);
INSERT INTO projects VALUES (5003, 'PRJ-C', 'Market Outreach', 'Global campaign launch', '2024-03-01', '2024-09-01', 104, 3);
INSERT INTO projects VALUES (5004, 'PRJ-D', 'Sales CRM', 'Implement new lead tracking', '2024-04-01', '2024-10-01', 105, 2);
INSERT INTO projects VALUES (5005, 'PRJ-E', 'Internal Audit', 'Quarterly compliance check', '2024-05-01', '2024-06-01', 101, 1);

INSERT INTO project_members VALUES (1, 5001, 101, 'Lead Architect', CURRENT_DATE);
INSERT INTO project_members VALUES (2, 5001, 102, 'DevOps Engineer', CURRENT_DATE);
INSERT INTO project_members VALUES (3, 5002, 103, 'UI Designer', CURRENT_DATE);
INSERT INTO project_members VALUES (4, 5003, 104, 'Campaign Manager', CURRENT_DATE);
INSERT INTO project_members VALUES (5, 5004, 105, 'Sales Lead', CURRENT_DATE);

INSERT INTO project_tasks VALUES (9001, 5001, 'Setup VPC', 'Configure subnets and gateways', 40, 100, '2024-02-01 17:00:00+00');
INSERT INTO project_tasks VALUES (9002, 5001, 'Data Migration', 'Sync SQL databases', 120, 45, '2024-11-01 17:00:00+00');
INSERT INTO project_tasks VALUES (9003, 5002, 'Wireframes', 'Create initial Figma mockups', 30, 80, '2024-04-01 17:00:00+00');
INSERT INTO project_tasks VALUES (9004, 5003, 'Ad Spend Analysis', 'Review last years ROI', 20, 0, '2024-07-01 17:00:00+00');
INSERT INTO project_tasks VALUES (9005, 5004, 'Integrate APIs', 'Connect to CRM endpoints', 60, 20, '2024-09-01 17:00:00+00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN qualification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(512);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_members ADD COLUMN start_date_override DATE;
ALTER TABLE project_members ADD COLUMN end_date_override DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_members ADD COLUMN clearance_date DATE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN travel_authorization_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vpn_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_path VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN manual_qa_steps TEXT;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN next_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_epic_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_notes TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN retention_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN talent_pool_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN training_certificate_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN critical_path_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE project_members ADD COLUMN project_contribution_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN daily_standup_availability BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_remaining_prediction INTEGER;
ALTER TABLE projects ADD COLUMN delivery_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_board_url VARCHAR(512)