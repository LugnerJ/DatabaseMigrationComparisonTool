DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    ssn_hash VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    department_id INTEGER REFERENCES departments(id),
    budget_allocated INTEGER,
    lead_employee_id INTEGER REFERENCES employees(id),
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    completion_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO lead_developer;

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN review_date DATE;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN reports_to INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000.00, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Marketing', 'Building B', 250000.00, 'Bob Jones');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Human Resources', 'Building C', 150000.00, 'Charlie Day');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1, 'Project Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Mike', 'Brown', 'mike.brown@corp.com', '2019-07-10', 70000, 2, 'Marketing Specialist');

INSERT INTO projects (title, start_date, end_date, status, priority, department_id, budget_allocated, lead_employee_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1, 50000, 2);
INSERT INTO projects (title, start_date, end_date, status, priority, department_id, budget_allocated, lead_employee_id) VALUES ('Web Redesign', '2023-06-01', '2023-11-01', 'Planning', 2, 1, 30000, 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-02-01', TRUE, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Data Migration', 1, '2023-03-01', FALSE, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 'Mockup Design', 3, '2023-07-01', FALSE, 60);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;

ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;

ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_vendor VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_vendor VARCHAR(255);

ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);