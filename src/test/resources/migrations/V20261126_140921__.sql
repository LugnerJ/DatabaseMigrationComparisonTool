DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    target_date DATE,
    achieved BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO analyst_user;
GRANT manager_role TO manager_user;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 101, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 102, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1001, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees VALUES (1002, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 'Active');
INSERT INTO projects VALUES (501, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (502, 'Brand Refresh', 2, '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks VALUES (1, 501, 'Setup environment', 1001, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (2, 501, 'Migrate databases', 1002, '2023-05-01', FALSE);
INSERT INTO project_milestones VALUES (10, 501, 'Infrastructure Ready', '2023-02-15', TRUE);
INSERT INTO project_milestones VALUES (11, 501, 'Data Sync Done', '2023-04-15', FALSE);
INSERT INTO project_assignments VALUES (1, 501, 1001, 'Lead Architect', 160);
INSERT INTO project_assignments VALUES (2, 501, 1002, 'DB Engineer', 120);
INSERT INTO project_assignments VALUES (3, 502, 1001, 'Consultant', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimated NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN laptop_assigned VARCHAR(50);
ALTER TABLE departments ADD COLUMN hr_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN external_vendor_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN skills_array VARCHAR(200);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN fiscal_quarter VARCHAR(2);
ALTER TABLE project_milestones ADD COLUMN capital_expenditure_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_proficiencies VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_value_score INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_milestones ADD COLUMN reporting_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_milestones ADD COLUMN meeting_id_link INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN travel_authorization_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE projects ADD COLUMN qbr_ready BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN refactor_needed BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN budget_variance_pct NUMERIC(5,2);
ALTER TABLE project_milestones ADD COLUMN signoff_electronic_signature_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workspace_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN equipment_return_date DATE;
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_key_card_group VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_allowance_yn BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_milestones ADD COLUMN archival_status BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN standby_on_call_status BOOLEAN;
ALTER TABLE departments ADD COLUMN public_facing_site_url TEXT;
ALTER TABLE departments ADD COLUMN billing_email_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_id_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_system_reference VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN performance_metrics_url TEXT;
ALTER TABLE project_milestones ADD COLUMN feedback_collection_yn BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_room_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hardware_lease_end_date DATE;
ALTER TABLE departments ADD COLUMN visitor_protocol_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_prefix VARCHAR(5);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_health_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_received_text TEXT;
ALTER TABLE project_tasks ADD COLUMN client_facing_yn BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN executive_summary_text TEXT;
ALTER TABLE project_milestones ADD COLUMN presentation_deck_path TEXT;
ALTER TABLE project_assignments ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER REFERENCES employees(emp_id)