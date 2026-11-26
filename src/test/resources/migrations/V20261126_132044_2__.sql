DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Tokyo');
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 'Full-time');
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 'Full-time');
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level) VALUES ('System Migration', 'Migrate DB to Postgres 16', '2023-01-01', '2024-01-01', 1, 1);
INSERT INTO project_milestones (project_id, name, due_date, notes) VALUES (1, 'Initial Schema', '2023-06-01', 'Complete initial design');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Research', 750000.00, 'Berlin', 'RES-001');
INSERT INTO employee_details (department_id, first_name, last_name, middle_name, email, hire_date, salary, status) VALUES (3, 'Alice', 'Wonder', 'Marie', 'alice.w@company.com', '2022-07-10', 95000, 'Contract');
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level, progress_percentage) VALUES ('AI Research', 'Develop new models', '2023-09-01', '2025-09-01', 2, 2, 10);
INSERT INTO project_milestones (project_id, name, due_date, complexity_score, notes) VALUES (2, 'Data Collection', '2023-12-01', 5, 'Gather datasets');
INSERT INTO project_assignments (project_id, employee_id, role_description, is_active) VALUES (2, 3, 'Data Scientist', TRUE);

ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

INSERT INTO departments (name, budget, location, internal_code, is_remote_enabled) VALUES ('Finance', 400000.00, 'Paris', 'FIN-001', TRUE);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, status, remote_worker) VALUES (2, 'Bob', 'Builder', 'bob.b@company.com', '2019-11-05', 70000, 'Full-time', TRUE);
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level, progress_percentage, budget_limit) VALUES ('Tax Compliance', 'Audit internal accounts', '2024-01-01', '2024-06-01', 3, 3, 5, 25000.00);
INSERT INTO project_milestones (project_id, name, due_date, complexity_score, category, notes) VALUES (3, 'Review Ledger', '2024-02-01', 3, 'Audit', 'Monthly review');
INSERT INTO project_assignments (project_id, employee_id, role_description, is_active, hours_allocated) VALUES (3, 1, 'Auditor', TRUE, 40);

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;

INSERT INTO departments (name, budget, location, internal_code, is_remote_enabled, department_head_id) VALUES ('Sales', 600000.00, 'Chicago', 'SAL-001', FALSE, 1);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, status, remote_worker, emergency_contact) VALUES (1, 'Charlie', 'Brown', 'c.brown@company.com', '2023-02-01', 65000, 'Full-time', FALSE, 'Lucy Van Pelt');
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level, progress_percentage, budget_limit, deployment_env) VALUES ('Q1 Campaign', 'Targeted marketing', '2024-01-01', '2024-03-31', 2, 2, 20, 50000.00, 'Production');
INSERT INTO project_milestones (project_id, name, due_date, complexity_score, category, approved_by_manager, notes) VALUES (1, 'Ad Design', '2024-01-15', 2, 'Creative', TRUE, 'Finalize art');
INSERT INTO project_assignments (project_id, employee_id, role_description, is_active, hours_allocated, access_level) VALUES (1, 3, 'Analyst', TRUE, 20, 2);

ALTER TABLE departments ADD COLUMN tier_level INTEGER;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER;

INSERT INTO departments (name, budget, location, internal_code, is_remote_enabled, department_head_id, tier_level) VALUES ('IT Support', 200000.00, 'Austin', 'IT-001', TRUE, 2, 1);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary, status, remote_worker, emergency_contact, certification_level) VALUES (1, 'Debra', 'Morgan', 'd.morgan@company.com', '2023-05-05', 75000, 'Full-time', TRUE, 'Dexter Morgan', 'Level 2');
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level, progress_percentage, budget_limit, deployment_env, repository_url) VALUES ('Helpdesk Portal', 'User support tool', '2024-02-01', '2024-08-01', 3, 3, 0, 100000.00, 'Staging', 'git@internal:helpdesk.git');
INSERT INTO project_milestones (project_id, name, due_date, complexity_score, category, approved_by_manager, sprint_id, notes) VALUES (2, 'Bug Fixes', '2024-02-15', 1, 'Development', FALSE, 101, 'Patching');
INSERT INTO project_assignments (project_id, employee_id, role_description, is_active, hours_allocated, access_level, reporting_line_manager_id) VALUES (2, 2, 'Support Lead', TRUE, 80, 3, 1)