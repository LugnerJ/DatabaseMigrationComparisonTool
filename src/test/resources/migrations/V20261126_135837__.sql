DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS reporting_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    salary NUMERIC(12, 2)
);
CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 2500000.00);
INSERT INTO projects (title, start_date, end_date, status, priority, budget_allocated) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1, 500000.00);
INSERT INTO projects (title, start_date, end_date, status, priority, budget_allocated) VALUES ('AI Integration', '2024-03-01', '2025-06-30', 'Planned', 2, 750000.00);
INSERT INTO projects (title, start_date, end_date, status, priority, budget_allocated) VALUES ('Data Warehouse', '2023-06-01', '2024-09-30', 'Completed', 3, 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 'Senior Developer', 120000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 'DevOps Engineer', 115000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', 2, 'HR Manager', 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Bob', 'Brown', 'bob.brown@example.com', 3, 'Sales Lead', 105000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 1, 'Junior Developer', 85000.00);
INSERT INTO employee_tasks (employee_id, task_name, due_date, complexity_level) VALUES (1, 'Refactor API', '2024-05-20 17:00:00', 5);
INSERT INTO employee_tasks (employee_id, task_name, due_date, complexity_level) VALUES (2, 'Setup K8s Cluster', '2024-06-15 17:00:00', 8);
INSERT INTO employee_tasks (employee_id, task_name, due_date, complexity_level) VALUES (4, 'Client Meeting', '2024-05-10 10:00:00', 3);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Infrastructure Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 5, 'Backend Developer');
GRANT SELECT ON departments, projects, employees, employee_tasks, project_assignments TO reporting_user;
GRANT INSERT, UPDATE, DELETE ON departments, projects, employees, employee_tasks, project_assignments TO migration_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN contact_person_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employee_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employee_tasks ADD COLUMN notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN public_website_url VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN manager_review_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(255)