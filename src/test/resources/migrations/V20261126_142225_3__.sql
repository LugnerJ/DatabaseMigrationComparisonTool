DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    department_head_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10),
    notes TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary INTEGER,
    department_id INTEGER,
    manager_id INTEGER,
    contact_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_department_id INTEGER,
    project_status VARCHAR(50),
    client_name VARCHAR(255),
    total_estimated_hours INTEGER
);

CREATE TABLE project_metadata (
    metadata_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    document_type VARCHAR(50),
    file_path VARCHAR(500),
    version_number INTEGER,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    uploaded_by VARCHAR(100)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    is_urgent BOOLEAN,
    assigned_by VARCHAR(100),
    task_category VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_metadata TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN social_security_last4 INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack_used TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_of_project VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_approval_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN comments_on_assignment TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_participation BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE employee_tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN time_spent_actual INTEGER;
ALTER TABLE employee_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE employee_tasks ADD COLUMN feedback_from_manager TEXT;
ALTER TABLE project_metadata ADD COLUMN encryption_status BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN storage_region VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN document_checksum VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN tag_list TEXT;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation, established_date) VALUES (1, 'Engineering', 'New York', 500000.00, '2020-01-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, established_date) VALUES (2, 'Human Resources', 'London', 200000.00, '2020-02-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, established_date) VALUES (3, 'Sales', 'Tokyo', 350000.00, '2020-03-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, established_date) VALUES (4, 'Marketing', 'Paris', 250000.00, '2020-04-01');
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, established_date) VALUES (5, 'Legal', 'Berlin', 150000.00, '2020-05-01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_title, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2021-06-01', 'Lead Engineer', 120000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_title, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-07-01', 'HR Manager', 90000, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_title, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2021-08-01', 'Sales Lead', 100000, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_title, salary, department_id) VALUES (104, 'David', 'Davis', 'david@example.com', '2021-09-01', 'Marketing Specialist', 85000, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_title, salary, department_id) VALUES (105, 'Eve', 'Evans', 'eve@example.com', '2021-10-01', 'Legal Counsel', 110000, 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department_id, project_status) VALUES (1001, 'Alpha', '2022-01-01', '2022-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department_id, project_status) VALUES (1002, 'Beta', '2022-02-01', '2022-11-30', 2, 2, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department_id, project_status) VALUES (1003, 'Gamma', '2022-03-01', '2022-10-31', 3, 3, 'Completed');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department_id, project_status) VALUES (1004, 'Delta', '2022-04-01', '2022-09-30', 1, 4, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_department_id, project_status) VALUES (1005, 'Epsilon', '2022-05-01', '2022-08-31', 2, 5, 'Suspended');