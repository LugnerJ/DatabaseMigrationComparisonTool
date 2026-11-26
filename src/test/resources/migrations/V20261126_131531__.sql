DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-01', 80000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-05-15', 90000, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, dept_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, completed) VALUES (1, 'Initial Database Schema', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, completed) VALUES (1, 'Refactor Queries', 2, '2023-03-01', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_alert BOOLEAN;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_bracket_info VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE employees ADD COLUMN bonus_percentage INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN cost_allocation_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_time_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN certification_requirement VARCHAR(100);