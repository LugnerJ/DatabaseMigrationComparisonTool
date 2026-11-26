DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS dev_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    complexity_level INTEGER,
    estimated_hours INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Backend Developer');
INSERT INTO projects (department_id, name, status, priority) VALUES (1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (department_id, name, status, priority) VALUES (2, 'Brand Refresh', 'Planning', 2);
INSERT INTO project_milestones (project_id, name, due_date) VALUES (1, 'Initial Analysis', '2024-06-01');
INSERT INTO project_milestones (project_id, name, due_date) VALUES (1, 'Infrastructure Setup', '2024-07-01');
INSERT INTO project_tasks (project_id, employee_id, title, complexity_level, estimated_hours) VALUES (1, 1, 'Architecture Design', 5, 40);
INSERT INTO project_tasks (project_id, employee_id, title, complexity_level, estimated_hours) VALUES (1, 2, 'API Integration', 4, 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Support', 80);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE employees RENAME COLUMN role_title TO job_function;
ALTER TABLE projects RENAME COLUMN description TO overview;
ALTER TABLE departments RENAME COLUMN location TO city;
ALTER TABLE project_milestones RENAME COLUMN name TO milestone_name;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_assignments RENAME COLUMN role_description TO assignment_role;
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_milestones ALTER COLUMN milestone_name TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN assignment_role TYPE VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_milestones ADD COLUMN summary TEXT;
ALTER TABLE project_milestones ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(1000);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1000);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_date DATE;
ALTER TABLE project_milestones ADD COLUMN fiscal_quarter VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN kpi_metric VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN kpi_target_value NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(500);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_billing_code VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN file_reference_path VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active_status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20)