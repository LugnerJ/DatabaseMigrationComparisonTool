DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_branches;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    fiscal_year INTEGER
);

CREATE TABLE department_branches (
    branch_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    branch_code VARCHAR(20),
    office_capacity INTEGER,
    opening_date DATE
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary INTEGER,
    performance_rating INTEGER,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    description TEXT,
    milestone_count INTEGER,
    risk_assessment VARCHAR(255)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employee_records(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    hours_logged INTEGER,
    assignment_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 101, 5000000, 2024);
INSERT INTO departments VALUES (2, 'Marketing', 102, 2000000, 2024);
INSERT INTO company_locations VALUES (10, 'North America', 'US', TRUE, CURRENT_TIMESTAMP);
INSERT INTO company_locations VALUES (11, 'Europe', 'DE', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employee_records VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 1, 95000, 5, TRUE);
INSERT INTO employee_records VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-06-15', 2, 85000, 4, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (501, 'Brand Refresh', '2024-03-01', '2024-09-30', 'Planning', 2);
INSERT INTO project_details VALUES (900, 500, 'Move legacy apps to AWS', 12, 'Medium');
INSERT INTO project_details VALUES (901, 501, 'New visual identity assets', 5, 'Low');
INSERT INTO project_members VALUES (1000, 500, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (1001, 501, 102, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (700, 500, 'Define Architecture', 101, 100, 40, 50);
INSERT INTO project_tasks VALUES (701, 501, 'Logo Design', 102, 200, 10, 10);
INSERT INTO project_assignments VALUES (800, 700, 101, 40, '2024-02-01');
INSERT INTO project_assignments VALUES (801, 701, 102, 10, '2024-04-01');

GRANT SELECT, INSERT, UPDATE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_details TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_admin;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_details TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN office_id INTEGER;
ALTER TABLE employee_records ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE employee_records ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN certifications TEXT;
ALTER TABLE employee_records ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE employee_records ADD COLUMN sick_days_left INTEGER;
ALTER TABLE employee_records ADD COLUMN salary_grade INTEGER;
ALTER TABLE employee_records ADD COLUMN pension_plan_id INTEGER;
ALTER TABLE employee_records ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN shoe_size VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN height_cm INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(150);
ALTER TABLE projects ADD COLUMN slack_channel_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_board_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN confluence_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_automated BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE projects ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN location_id INTEGER;
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN secretary_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_goals TEXT;
ALTER TABLE departments ADD COLUMN organization_tier INTEGER;
ALTER TABLE departments ADD COLUMN team_culture_score INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN workspace_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN procurement_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE department_branches ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE department_branches ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE department_branches ADD COLUMN city VARCHAR(100);
ALTER TABLE department_branches ADD COLUMN state_province VARCHAR(100);
ALTER TABLE department_branches ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE department_branches ADD COLUMN is_headquarters BOOLEAN DEFAULT FALSE;
ALTER TABLE department_branches ADD COLUMN security_level INTEGER;
ALTER TABLE department_branches ADD COLUMN connectivity_type VARCHAR(50);
ALTER TABLE department_branches ADD COLUMN vpn_subnet VARCHAR(50);
ALTER TABLE department_branches ADD COLUMN emergency_evac_zone VARCHAR(50);
ALTER TABLE department_branches ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE department_branches ADD COLUMN parking_available BOOLEAN DEFAULT TRUE;
ALTER TABLE department_branches ADD COLUMN public_transit_nearby BOOLEAN DEFAULT TRUE;
ALTER TABLE department_branches ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE department_branches ADD COLUMN site_manager_id INTEGER;
ALTER TABLE department_branches ADD COLUMN last_inspection_date DATE;
ALTER TABLE department_branches ADD COLUMN inspection_result VARCHAR(50);
ALTER TABLE department_branches ADD COLUMN facility_maintenance_budget NUMERIC(12, 2)