DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS john_doe;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE john_doe WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary_level INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'planned',
    priority_score INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours NUMERIC(6, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 6);
INSERT INTO projects (title, status, priority_score, start_date) VALUES ('Migration Alpha', 'active', 10, '2023-01-01');
INSERT INTO projects (title, status, priority_score, start_date) VALUES ('System Upgrade', 'planned', 8, '2023-06-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40.5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Backend API Implementation', 2, 80.0);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;
GRANT employee_role TO john_doe;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(15);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(75);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(30);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(255);
ALTER TABLE departments RENAME COLUMN office_location TO site_name;
ALTER TABLE employees RENAME COLUMN salary_level TO pay_grade;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO duration_hours;
ALTER TABLE project_assignments RENAME COLUMN assignment_date TO active_since;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_total DECIMAL(18, 2);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE employees DROP COLUMN phone_number;
ALTER TABLE projects DROP COLUMN client_reference;
ALTER TABLE project_tasks DROP COLUMN difficulty_rating;
ALTER TABLE project_assignments DROP COLUMN cost_center_code;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_text TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN remarks_field TEXT;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN budget_total SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN deadline_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN allocated_percentage SET DEFAULT 100;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE projects RENAME TO active_initiatives;
ALTER TABLE project_tasks RENAME TO initiative_tasks;
ALTER TABLE project_assignments RENAME TO resource_allocations;