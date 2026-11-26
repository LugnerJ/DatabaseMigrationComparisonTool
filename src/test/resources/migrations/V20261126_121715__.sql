DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date DATE,
    role_description VARCHAR(255)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Alice', 'Johnson', 'alice.johnson@company.com', 2, '2019-11-05', 70000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, department_id) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 200000.00, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, department_id) VALUES (502, 'Brand Overhaul', '2023-08-15', '2023-12-15', 50000.00, 'Planning', 2);

INSERT INTO tasks (task_id, project_id, task_description, priority, deadline, estimated_hours) VALUES (1001, 501, 'Setup Kubernetes Cluster', 1, '2023-09-01 17:00:00', 40);
INSERT INTO tasks (task_id, project_id, task_description, priority, deadline, estimated_hours) VALUES (1002, 501, 'Migrate Databases', 1, '2023-10-01 17:00:00', 80);
INSERT INTO tasks (task_id, project_id, task_description, priority, deadline, estimated_hours) VALUES (1003, 502, 'Create Social Media Assets', 2, '2023-09-15 12:00:00', 20);

INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_description) VALUES (9001, 101, 1001, '2023-06-05', 'Lead DevOps');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_description) VALUES (9002, 102, 1002, '2023-06-05', 'Database Architect');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, role_description) VALUES (9003, 103, 1003, '2023-08-20', 'Marketing Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN qualification VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_feedback TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN last_review_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_count INTEGER;
ALTER TABLE tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE tasks ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE tasks ADD COLUMN owner_team_id INTEGER;

ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN total_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_system_software VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN external_public_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;

ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN resource_utilization_percent NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_manager_approval BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN conflict_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN travel_expenses_incurred NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN temporary_access_key VARCHAR(100);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN deadline SET NOT NULL;
ALTER TABLE departments ALTER COLUMN location SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;