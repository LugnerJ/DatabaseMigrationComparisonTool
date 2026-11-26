DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS analytics_reader;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_description TEXT,
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;

GRANT SELECT ON departments TO analytics_reader;
GRANT SELECT ON employees TO analytics_reader;
GRANT SELECT ON projects TO analytics_reader;
GRANT SELECT ON project_milestones TO analytics_reader;
GRANT SELECT ON employee_tasks TO analytics_reader;
GRANT SELECT ON project_assignments TO analytics_reader;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, 90000);

INSERT INTO projects (title, status, priority) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (title, status, priority) VALUES ('Mobile App Launch', 'Planning', 2);
INSERT INTO projects (title, status, priority) VALUES ('Internal Portal Redesign', 'Completed', 3);
INSERT INTO projects (title, status, priority) VALUES ('Marketing Campaign', 'In Progress', 2);
INSERT INTO projects (title, status, priority) VALUES ('Annual Audit', 'Pending', 1);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 - Infrastructure', '2024-06-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 2 - Data Migration', '2024-08-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Design Review', '2024-09-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Frontend Deployment', '2024-05-20');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (4, 'Social Media Blast', '2024-10-01');

INSERT INTO employee_tasks (employee_id, task_description, hours_allocated) VALUES (1, 'Set up Kubernetes cluster', 40);
INSERT INTO employee_tasks (employee_id, task_description, hours_allocated) VALUES (2, 'Optimize database queries', 25);
INSERT INTO employee_tasks (employee_id, task_description, hours_allocated) VALUES (3, 'Create marketing assets', 30);
INSERT INTO employee_tasks (employee_id, task_description, hours_allocated) VALUES (4, 'Process onboarding documents', 15);
INSERT INTO employee_tasks (employee_id, task_description, hours_allocated) VALUES (5, 'Prepare sales pitch deck', 20);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'UX Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 3, 'Content Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 5, 'Sales Liaison');

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(5);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_milestones ADD COLUMN complexity_level VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE employee_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN task_count INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN cost_impact NUMERIC(15, 2);
ALTER TABLE employee_tasks ADD COLUMN hours_actual INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN department_impact VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN audit_trail VARCHAR(255);