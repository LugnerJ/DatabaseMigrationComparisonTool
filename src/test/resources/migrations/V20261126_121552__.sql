DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS app_service_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    birth_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_meta (
    meta_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    client_name VARCHAR(255),
    contract_value INTEGER,
    compliance_required BOOLEAN,
    last_audit_date DATE,
    internal_notes TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    hours_actual INTEGER,
    category VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    start_date DATE,
    allocation_percentage INTEGER
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000, 101, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'ENG-01');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2000000, 102, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'MKT-01');
INSERT INTO departments VALUES (3, 'HR', 'Building C', 1000000, 103, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'HR-01');
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 3000000, 104, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'SLS-01');
INSERT INTO departments VALUES (5, 'IT', 'Building E', 1500000, 105, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'IT-01');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 1, 90000, 'Lead', TRUE, '555-0101', 'Street 1', 'NY', 'NY', '10001', '1980-01-01', 'A');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2020-02-01', 2, 85000, 'Manager', TRUE, '555-0102', 'Street 2', 'NY', 'NY', '10002', '1982-02-01', 'B');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2020-03-01', 3, 75000, 'Coordinator', TRUE, '555-0103', 'Street 3', 'NY', 'NY', '10003', '1985-03-01', 'C');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bwhite@corp.com', '2020-04-01', 4, 95000, 'Director', TRUE, '555-0104', 'Street 4', 'NY', 'NY', '10004', '1988-04-01', 'D');
INSERT INTO employees VALUES (105, 'Charlie', 'Black', 'cblack@corp.com', '2020-05-01', 5, 80000, 'Admin', TRUE, '555-0105', 'Street 5', 'NY', 'NY', '10005', '1990-05-01', 'E');

INSERT INTO projects VALUES (1, 'Apollo', '2023-01-01', '2023-12-31', 'Active', 1, 'Main Project', 'SpaceX');
INSERT INTO projects VALUES (2, 'Zeus', '2023-02-01', '2023-11-30', 'Planned', 2, 'Secondary', 'NASA');
INSERT INTO projects VALUES (3, 'Hera', '2023-03-01', '2023-10-31', 'On-Hold', 3, 'Tertiary', 'ESA');
INSERT INTO projects VALUES (4, 'Poseidon', '2023-04-01', '2023-09-30', 'Completed', 4, 'Quaternary', 'JAXA');
INSERT INTO projects VALUES (5, 'Ares', '2023-05-01', '2023-08-31', 'Active', 5, 'Quinary', 'CSA');

INSERT INTO project_meta VALUES (1, 1, 'Client A', 100000, TRUE, '2023-06-01', 'Confidential');
INSERT INTO project_meta VALUES (2, 2, 'Client B', 200000, FALSE, '2023-06-02', 'N/A');
INSERT INTO project_meta VALUES (3, 3, 'Client C', 300000, TRUE, '2023-06-03', 'Review Required');
INSERT INTO project_meta VALUES (4, 4, 'Client D', 400000, FALSE, '2023-06-04', 'Archive');
INSERT INTO project_meta VALUES (5, 5, 'Client E', 500000, TRUE, '2023-06-05', 'Ongoing');

INSERT INTO tasks VALUES (1, 1, 'Design', 101, '2023-07-01', FALSE, 40, 0, 'Dev', 1, NULL);
INSERT INTO tasks VALUES (2, 2, 'Build', 102, '2023-07-02', FALSE, 80, 0, 'Dev', 2, 1);
INSERT INTO tasks VALUES (3, 3, 'Test', 103, '2023-07-03', FALSE, 20, 0, 'QA', 3, 2);
INSERT INTO tasks VALUES (4, 4, 'Deploy', 104, '2023-07-04', TRUE, 10, 10, 'Ops', 4, 3);
INSERT INTO tasks VALUES (5, 5, 'Monitor', 105, '2023-07-05', TRUE, 50, 45, 'Ops', 5, 4);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', '2023-01-01', 100, 'Primary');
INSERT INTO project_assignments VALUES (2, 2, 102, 'Dev', '2023-02-01', 50, 'Secondary');
INSERT INTO project_assignments VALUES (3, 3, 103, 'QA', '2023-03-01', 25, 'Support');
INSERT INTO project_assignments VALUES (4, 4, 104, 'Ops', '2023-04-01', 100, 'Manager');
INSERT INTO project_assignments VALUES (5, 5, 105, 'Admin', '2023-05-01', 10, 'Assistant');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;

ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE project_meta ALTER COLUMN client_name TYPE VARCHAR(300);

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_office_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);

ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id VARCHAR(100);
ALTER TABLE project_meta ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE employees ADD COLUMN performance_rating_2023 INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN task_complexity_index FLOAT8;
ALTER TABLE project_assignments ADD COLUMN billable_hours_limit INTEGER;

ALTER TABLE employees ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_system_link VARCHAR(500);
ALTER TABLE project_meta ADD COLUMN legal_doc_reference VARCHAR(500);

ALTER TABLE employees ADD COLUMN languages_spoken VARCHAR(255);
ALTER TABLE departments ADD COLUMN infrastructure_vendor VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN hardware_requirements VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;

ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_access_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_meta ADD COLUMN escrow_provider VARCHAR(255);

ALTER TABLE employees ADD COLUMN LinkedIn_Profile VARCHAR(500);
ALTER TABLE departments ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_meta ADD COLUMN quarterly_review_cycle INTEGER;

ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN;
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_rights_level VARCHAR(50);

ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN QA_signoff_required BOOLEAN;
ALTER TABLE project_meta ADD COLUMN external_audit_firm VARCHAR(255)