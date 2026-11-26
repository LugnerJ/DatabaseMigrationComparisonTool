DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT developer_role TO project_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000, 'Building E');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 90000, 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Robert', 'Brown', 'robert.brown@company.com', '2019-11-05', 70000, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Alice', 'White', 'alice.white@company.com', '2022-06-10', 65000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Charlie', 'Black', 'charlie.black@company.com', '2023-01-20', 75000, 'Sales Representative');
INSERT INTO projects (name, manager_id, start_date, end_date, status, priority) VALUES ('Alpha', 1, '2023-01-01', '2023-12-31', 'active', 1);
INSERT INTO projects (name, manager_id, start_date, end_date, status, priority) VALUES ('Beta', 2, '2023-02-01', '2023-11-30', 'planning', 2);
INSERT INTO projects (name, manager_id, start_date, end_date, status, priority) VALUES ('Gamma', 1, '2023-03-01', '2024-03-01', 'active', 3);
INSERT INTO projects (name, manager_id, start_date, end_date, status, priority) VALUES ('Delta', 2, '2023-04-01', '2024-04-01', 'active', 1);
INSERT INTO projects (name, manager_id, start_date, end_date, status, priority) VALUES ('Epsilon', 1, '2023-05-01', '2024-05-01', 'planning', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, is_completed) VALUES (1, 'Setup environment', 'Initialize repo and database', 1, '2023-01-15', TRUE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, is_completed) VALUES (1, 'Design schema', 'Define table structures', 2, '2023-01-20', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, is_completed) VALUES (2, 'Market research', 'Analyze competitors', 4, '2023-02-15', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, is_completed) VALUES (3, 'API Integration', 'Connect to external services', 1, '2023-03-15', FALSE);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, is_completed) VALUES (4, 'Client meeting', 'Discuss project requirements', 5, '2023-04-15', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 1, 'Tech Lead', 160);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 1, 'Developer', 120);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (4, 2, 'Marketing', 80);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 3, 'Architect', 200);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (5, 4, 'Sales Lead', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN sub_unit_of INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50)