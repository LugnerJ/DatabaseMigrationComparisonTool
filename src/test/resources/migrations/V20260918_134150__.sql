DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    total_budget INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO departments (name, office_location, budget_code, manager_name) VALUES ('Engineering', 'Building A', 1001, 'Alice');
INSERT INTO departments (name, office_location, budget_code, manager_name) VALUES ('Marketing', 'Building B', 1002, 'Bob');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) 
VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15', 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000, '2019-03-22', 'Lead Dev');

INSERT INTO projects (title, description, start_date, status, priority, owner_id, total_budget) 
VALUES ('Migration V1', 'Database migration project', '2023-01-01', 'In Progress', 1, 2, 50000);

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours, severity_level) 
VALUES (1, 1, 'Setup Schema', '2023-12-31', 40, 'High');

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours, severity_level) 
VALUES (1, 2, 'Review Migration', '2023-12-30', 20, 'Medium');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN permanent_address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN public_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;