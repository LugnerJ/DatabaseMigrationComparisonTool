DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    due_date DATE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    estimated_hours INTEGER
);

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 500000.00, 'Building A', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 250000.00, 'Building B', '2021-03-15');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Finance', 300000.00, 'Building C', '2019-07-20');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-02-01', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2020-05-10', 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2021-04-01', 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, '2019-08-15', 88000.00);

INSERT INTO projects (title, description, start_date, budget, priority) VALUES ('Alpha Platform', 'Core system migration', '2023-01-01', 100000.00, 1);
INSERT INTO projects (title, description, start_date, budget, priority) VALUES ('Beta Campaign', 'Market outreach', '2023-06-01', 50000.00, 2);

INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1, 1, 'Lead Developer', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1, 2, 'Systems Architect', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (2, 3, 'Campaign Manager', '2023-06-02');

INSERT INTO project_tasks (project_id, title, due_date, status, assigned_to, priority_level) VALUES (1, 'DB Setup', '2023-02-01', 'COMPLETED', 1, 1);
INSERT INTO project_tasks (project_id, title, due_date, status, assigned_to, priority_level) VALUES (1, 'UI Design', '2023-03-01', 'IN_PROGRESS', 2, 2);
INSERT INTO project_tasks (project_id, title, due_date, status, assigned_to, priority_level) VALUES (2, 'Ad Creative', '2023-07-01', 'PENDING', 3, 1);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_review_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN cubicle_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_server VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN meeting_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN meeting_time TIME;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN deliverables TEXT;
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_period_months INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_revenue_generating BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_entity VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN holiday_schedule_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN asset_management_system VARCHAR(100);
ALTER TABLE departments ADD COLUMN required_certification_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score NUMERIC(3, 1);