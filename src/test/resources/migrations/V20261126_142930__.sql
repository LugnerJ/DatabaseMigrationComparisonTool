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
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);

INSERT INTO projects (title, start_date, end_date, department_id, status) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 1, 'Active');
INSERT INTO projects (title, start_date, end_date, department_id, status) VALUES ('Cloud Integration', '2024-03-01', '2024-09-30', 1, 'Planning');

INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed) VALUES (1, 'Schema Design', '2024-02-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, deadline, is_completed) VALUES (1, 'Data Loading', '2024-04-01', FALSE);

INSERT INTO project_tasks (milestone_id, description, priority, estimated_hours) VALUES (1, 'Define tables', 1, 40);
INSERT INTO project_tasks (milestone_id, description, priority, estimated_hours) VALUES (1, 'Create indices', 2, 20);
INSERT INTO project_tasks (milestone_id, description, priority, estimated_hours) VALUES (2, 'Export CSV', 1, 10);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Data Specialist');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_weight INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_overdue BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN internal_ref VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN favorite_language VARCHAR(50)