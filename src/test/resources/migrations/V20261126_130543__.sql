DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_milestones TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT manager_role TO analyst_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id UUID;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS work_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_id INTEGER;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22');
INSERT INTO projects (title, description, status, manager_id) VALUES ('Alpha', 'Core infrastructure', 'Active', 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1', '2024-06-01');
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (1, 'Setup Database', 1);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Support Developer');
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 80000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building E', 120000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building F', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building G', 90000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-11');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Dana', 'White', 'dana@company.com', 3, '2022-05-20');
INSERT INTO projects (title, description, status, manager_id) VALUES ('Beta', 'Market research', 'Planning', 2);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Discovery', '2024-08-01');
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (2, 'Competitor Analysis', 2);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Analyst');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 2, 'Coordinator');
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building H', 110000.00);
INSERT INTO departments (name, location, budget) VALUES ('IT Operations', 'Building I', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Product', 'Building J', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Adams', 'eve@company.com', 4, '2023-01-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Frank', 'Wright', 'frank@company.com', 5, '2023-02-15');
INSERT INTO projects (title, description, status, manager_id) VALUES ('Gamma', 'Legal audit', 'On-Hold', 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Compliance', '2024-12-31');
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (3, 'Risk assessment', 1);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 3, 'Auditor');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (6, 3, 'Legal Counsel');
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS operational_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS iso_certification_date DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skill_set VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS supervisor_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS time_tracking_enabled BOOLEAN DEFAULT TRUE;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;