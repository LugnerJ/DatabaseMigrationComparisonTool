DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    years_of_experience INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    complexity_score INTEGER DEFAULT 1,
    is_critical BOOLEAN DEFAULT FALSE,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 92000, 1, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Robert', 'Brown', 'robert.brown@example.com', '2021-06-10', 70000, 2, 'Marketing Manager');
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 100000, 'in_progress', 2);
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Brand Refresh', 'Update visual identity', '2023-05-01', '2023-08-01', 50000, 'planned', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, complexity_score) VALUES (1, 'Data Backup', 1, '2023-02-01', 100, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, complexity_score) VALUES (1, 'Server Provisioning', 2, '2023-03-15', 50, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, complexity_score) VALUES (2, 'Logo Design', 3, '2023-06-01', 10, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, complexity_score) VALUES (2, 'Market Analysis', 3, '2023-07-01', 0, 4);
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 3, 'Project Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN needs_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contract_expiry DATE;