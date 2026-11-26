DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    headquarters_address VARCHAR(500),
    website_url VARCHAR(255),
    notes TEXT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    floor_number INT,
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_code VARCHAR(10),
    is_operational BOOLEAN DEFAULT TRUE,
    internal_description TEXT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    ssn_hash VARCHAR(64),
    emergency_contact VARCHAR(255),
    years_of_experience INT,
    bonus_percentage DECIMAL(5, 2),
    last_review_date DATE,
    skill_set TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    budget_allocated NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_public BOOLEAN,
    project_manager_id INT,
    completion_percentage INT,
    objective TEXT,
    risk_assessment TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    assigned_to_id INT REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority VARCHAR(20),
    dependency_task_id INT,
    verification_status VARCHAR(50),
    reviewer_comments TEXT,
    created_by_user VARCHAR(100),
    metadata_tags TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_per_week INT,
    is_primary_role BOOLEAN,
    access_level VARCHAR(50),
    assignment_status VARCHAR(50),
    notes TEXT,
    internal_ref_code VARCHAR(50),
    approved_by_manager BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE organizations ADD COLUMN internal_rating INT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);

INSERT INTO organizations VALUES (1, 'Tech Corp', 'Software', '2000-01-01', 'contact@techcorp.com', TRUE, '12345', 'Silicon Valley', 'www.techcorp.com', 'Primary office');
INSERT INTO departments VALUES (1, 1, 'Engineering', 500000.00, 2, 'Jane Doe', CURRENT_TIMESTAMP, 'ENG01', TRUE, 'Core dev team');
INSERT INTO employees VALUES (1, 1, 'John', 'Smith', 'john.smith@techcorp.com', '2020-05-15', 85000.00, 'Senior Dev', TRUE, 'hashed_val_1', 'Jane Smith', 5, 5.00, '2023-01-10', 'Java, SQL, Python');
INSERT INTO projects VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00, 20000.00, 'ACME Inc', TRUE, 1, 20, 'Migrate to AWS', 'Low risk');
INSERT INTO project_tasks VALUES (1, 1, 'Setup Env', 'Create VPC', '2023-02-01 10:00:00', 1, FALSE, 40, 10, 'High', NULL, 'Pending', 'None', 'admin', 'infra');
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead Architect', '2023-01-01', '2023-12-31', 40, TRUE, 'Admin', 'Active', 'Primary contributor', 'CC001', TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);