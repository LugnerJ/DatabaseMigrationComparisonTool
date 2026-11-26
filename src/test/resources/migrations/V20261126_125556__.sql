DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS read_only_role;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    description TEXT,
    priority INTEGER
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE read_only_role;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO read_only_role;
GRANT SELECT ON employees TO read_only_role;
GRANT SELECT ON projects TO read_only_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO analyst_role;
GRANT analyst_role TO manager_user;
GRANT read_only_role TO manager_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 85000.00, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 75000.00, 'Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 65000.00, 'Marketing Specialist');
INSERT INTO projects (project_id, name, department_id, status, priority) VALUES (1, 'Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (project_id, name, department_id, status, priority) VALUES (2, 'Website Redesign', 2, 'Planning', 2);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date) VALUES (1, 1, 'Infrastructure Setup', '2024-06-01');
INSERT INTO project_milestones (milestone_id, project_id, title, due_date) VALUES (2, 1, 'Database Migration', '2024-07-01');
INSERT INTO project_tasks (task_id, milestone_id, task_name, assigned_to, estimated_hours) VALUES (1, 1, 'Configure VPC', 101, 20);
INSERT INTO project_tasks (task_id, milestone_id, task_name, assigned_to, estimated_hours) VALUES (2, 1, 'Set up Security Groups', 102, 10);
INSERT INTO project_tasks (task_id, milestone_id, task_name, assigned_to, estimated_hours) VALUES (3, 2, 'Dump Data', 101, 40);
INSERT INTO project_tasks (task_id, milestone_id, task_name, assigned_to, estimated_hours) VALUES (4, 2, 'Restore Data', 102, 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'DevOps Support');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'Project Coordinator');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_milestones ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN status_flags INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_link VARCHAR(512);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN audit_trail_id UUID;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100)