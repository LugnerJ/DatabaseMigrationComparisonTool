DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    code CHAR(5) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(500),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    status VARCHAR(50),
    years_of_experience INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    status VARCHAR(50),
    total_estimated_hours INTEGER,
    client_name VARCHAR(255),
    notes TEXT,
    created_by VARCHAR(100),
    last_modified_by VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    hours_worked INTEGER,
    description TEXT,
    difficulty_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    milestone_name VARCHAR(255),
    category VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT, INSERT, UPDATE ON employees TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO worker_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_check_date DATE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);

INSERT INTO departments (name, location, budget, code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (name, location, budget, code) VALUES ('Marketing', 'Building B', 200000.00, 'MKT01');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000);
INSERT INTO projects (name, department_id, status, project_code) VALUES ('Website Redesign', 1, 'In Progress', 'PRJ-001');
INSERT INTO project_tasks (project_id, task_name, status, hours_worked) VALUES (1, 'Setup DB', 'Done', 10);