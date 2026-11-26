DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_user_app;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    emergency_contact VARCHAR(100),
    office_phone VARCHAR(20),
    home_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    tags VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER,
    client_name VARCHAR(100),
    contract_number VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_by VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE,
    priority_level VARCHAR(10),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE,
    role_in_project VARCHAR(50),
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE db_user_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO db_user_app;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Sales', 250000.00, 'Chicago');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (3, 'HR', 100000.00, 'Los Angeles');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, 'Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 75000.00, 1, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-10', 90000.00, 2, 'Sales Lead');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, status, manager_id) VALUES (501, 'Database Migration', '2023-06-01', '2023-12-31', 1, 50000.00, 'Active', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, status, manager_id) VALUES (502, 'Cloud Transition', '2024-01-01', '2024-06-30', 2, 75000.00, 'Planning', 101);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage, priority_level) VALUES (1001, 501, 'Schema Design', 102, '2023-07-01', 100, 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage, priority_level) VALUES (1002, 501, 'Data Cleaning', 102, '2023-08-01', 50, 'Medium');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_date, role_in_project, hours_per_week) VALUES (9001, 501, 102, '2023-06-01', 'Lead Developer', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_date, role_in_project, hours_per_week) VALUES (9002, 502, 102, '2024-01-01', 'Developer', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(200);
ALTER TABLE projects ADD COLUMN version_control_repo VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_compliance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN testing_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN external_dependency VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN mailing_list_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(200);
ALTER TABLE departments ADD COLUMN security_access_level VARCHAR(20)