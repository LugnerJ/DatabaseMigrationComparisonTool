DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    project_id INTEGER NOT NULL REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT ON employee_performance TO report_user;
GRANT SELECT ON project_tasks TO report_user;

GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO analyst_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Building B', 150000.00, 'HR-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building C', 250000.00, 'MKT-001');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00, 1, '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 92000.00, 1, '555-0102');

INSERT INTO projects (title, start_date, status, priority, client_name, budget_allocated) 
VALUES ('Cloud Migration', '2023-06-01', 'In Progress', 1, 'Acme Corp', 100000.00);

INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, effort_hours, complexity_score) 
VALUES (1, 'Database Schema Design', 'Define normalized tables', '2023-07-01', 1, 40.00, 5);

INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_id) 
VALUES (1, '2023-12-01', 5, 'Excellent performance on database migration', 2);

-- Finalizing structural setup
ALTER TABLE projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_by INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE employee_performance ADD COLUMN IF NOT EXISTS bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_room VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES employees(id);