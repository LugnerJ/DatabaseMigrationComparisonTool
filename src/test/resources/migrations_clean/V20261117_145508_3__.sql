DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    status VARCHAR(20),
    job_title VARCHAR(50),
    office_room VARCHAR(10),
    phone_ext VARCHAR(5),
    is_remote BOOLEAN,
    emergency_contact VARCHAR(100),
    contract_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INT REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority INT,
    phase VARCHAR(20),
    description TEXT,
    client_name VARCHAR(100),
    estimated_hours INT,
    actual_hours INT,
    is_billable BOOLEAN,
    currency VARCHAR(3),
    region VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(100),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    task_notes TEXT,
    dependency_task_id INT,
    last_modified_by VARCHAR(50),
    version_number INT,
    approval_status VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN national_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN children_count INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost INT;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', 'Building A', TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 500000, 'Alice Manager');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 80000, 'Active', 'Developer', '101', '5555', FALSE, 'Jane Doe', 'FullTime', 'M', '1990-01-01', 'ID12345', 1, 'P123', 'ACC1', 'A+', '555-0101', 'Jane', 0);
INSERT INTO projects VALUES (1001, 'Cloud Migration', 101, '2023-01-01', '2024-01-01', 1, 'Planning', 'Migrate to cloud', 'Client X', 1000, 100, TRUE, 'USD', 'NorthAmerica', 'PROJ-01', 'High', TRUE, 1, 'CompanyFunds', 'http://docs.corp', 'Secret');
INSERT INTO project_tasks VALUES (5001, 1001, 101, 'Setup Servers', '2023-02-01', FALSE, 5, 'Initial infra setup', NULL, 'Admin', 1, 'Pending', 5000, 'InfraGroup', TRUE, 'None', '/path/doc', 20, TRUE);