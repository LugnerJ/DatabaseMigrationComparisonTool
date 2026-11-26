DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    last_review_date DATE,
    years_experience INTEGER,
    job_title VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact_name VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    estimated_cost INTEGER,
    actual_cost INTEGER,
    client_name VARCHAR(100),
    project_description TEXT,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INTEGER,
    task_type VARCHAR(50),
    hours_allocated INTEGER,
    milestone_marker BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 1000000);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 1, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 75000, 2, 'Marketing Lead');

INSERT INTO projects (project_name, status, priority_level, manager_id, client_name) VALUES ('Cloud Migration', 'In Progress', 1, 1, 'Global Tech');
INSERT INTO projects (project_name, status, priority_level, manager_id, client_name) VALUES ('Brand Refresh', 'Planning', 2, 3, 'Retail Hub');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, hours_allocated) VALUES (1, 'Setup Servers', 1, 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, hours_allocated) VALUES (1, 'Database Schema', 2, 2, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency_per_month INTEGER;
ALTER TABLE projects ADD COLUMN average_downtime_minutes INTEGER;
ALTER TABLE projects ADD COLUMN security_compliance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN ci_cd_pipeline_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN dev_environment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN prod_environment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN business_value_score INTEGER;
ALTER TABLE projects ADD COLUMN market_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(200);