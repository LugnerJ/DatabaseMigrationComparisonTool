DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(200)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    description TEXT,
    archive_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_per_week NUMERIC(5, 2),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_score INTEGER,
    notes TEXT,
    estimated_effort_hours NUMERIC(6, 2),
    actual_effort_hours NUMERIC(6, 2),
    creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP,
    milestone_name VARCHAR(100),
    tag_list TEXT
);

INSERT INTO departments (dept_id, dept_name, location, budget, established_date, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget, established_date, internal_code) VALUES (2, 'Operations', 'Building B', 250000.00, '2020-06-01', 'OPS-002');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2021-03-15', 85000.00, 1, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2022-01-10', 70000.00, 1, 'Junior Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, project_manager_id, status) VALUES (101, 'Migration V2', '2023-01-01', '2023-12-31', 100000.00, 1, 'In Progress');
INSERT INTO project_members (assignment_id, project_id, employee_id, role_description, hours_per_week, joined_date) VALUES (1, 101, 2, 'Core Developer', 40.00, '2023-01-05');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority_score, estimated_effort_hours) VALUES (1001, 101, 'Design DB Schema', 2, '2023-02-01', 10, 20.00);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN remote_work_permitted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN weekly_cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_role_level INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE project_members ADD COLUMN assigned_seat_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN technical_debt_index NUMERIC(4, 2);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_assembly_point VARCHAR(50);
ALTER TABLE project_members ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN external_id_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN employment_contract_status VARCHAR(20);