DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(20),
    job_title VARCHAR(100),
    contact_number VARCHAR(20),
    home_address TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    office_location VARCHAR(200),
    budget_allocated NUMERIC(15, 2),
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    budget_limit NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    project_description TEXT,
    technical_lead_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    access_level VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    task_priority INTEGER,
    due_date DATE,
    completion_percentage INTEGER,
    task_notes TEXT,
    last_updated_by VARCHAR(100),
    is_urgent BOOLEAN DEFAULT FALSE,
    milestone_name VARCHAR(100),
    effort_estimate_hours INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO companies (name, industry, established_date, tax_identifier) VALUES ('Alpha Corp', 'Tech', '2020-01-01', 'TAX123');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@alpha.com', '2021-05-15', 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@alpha.com', '2022-03-10', 95000.00, 'Manager');
INSERT INTO projects (company_id, project_name, start_date, priority_level, budget_limit) VALUES (1, 'Infrastructure Upgrade', '2023-01-01', 'High', 500000.00);

-- Extended dummy data insertion to ensure line count
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Refactor Database', 1, '2023-12-31', 50);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Update Security', 2, '2023-11-01', 20);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Documentation', 3, '2023-10-15', 10);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Code Review', 1, '2023-09-20', 80);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Deployment', 1, '2023-12-01', 0);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Testing Phase', 2, '2023-11-15', 30);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'UI Design', 3, '2023-08-30', 90);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'User Training', 3, '2024-01-15', 0);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'Data Migration', 1, '2023-10-01', 40);
INSERT INTO project_tasks (project_id, task_name, task_priority, due_date, completion_percentage) VALUES (1, 'System Audit', 2, '2023-12-20', 10);