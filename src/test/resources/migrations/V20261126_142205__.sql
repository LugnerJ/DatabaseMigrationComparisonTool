DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    task_order INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT, INSERT ON project_tasks TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 750000.00, 'Seattle');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 80000, 'Backend Dev');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 70000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@example.com', '2022-07-10', 65000, 'HR Coordinator');
INSERT INTO projects (department_id, title, description, start_date, priority, status) VALUES (1, 'System Migration', 'Migrate to Postgres 16', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (department_id, title, description, start_date, priority, status) VALUES (2, 'Campaign Alpha', 'Launch Q1 Campaign', '2023-02-01', 2, 'Planning');
INSERT INTO project_tasks (project_id, title, task_order, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, title, task_order, estimated_hours) VALUES (1, 'Data Migration', 2, 80);
INSERT INTO project_tasks (project_id, title, task_order, estimated_hours) VALUES (2, 'Ad Creative', 1, 20);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Lead');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'CREATE', 'admin', 'Project 1 initialized');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 1, 'CREATE', 'admin', 'Employee 1 onboarded');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 1, 'CREATE', 'admin', 'Engineering dept created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'CREATE', 'admin', 'Project 2 initialized');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 2, 'CREATE', 'admin', 'Employee 2 onboarded');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 2, 'CREATE', 'admin', 'Marketing dept created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 1, 'CREATE', 'admin', 'Task 1 added');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 2, 'CREATE', 'admin', 'Task 2 added');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 3, 'CREATE', 'admin', 'Task 3 added');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 1, 'CREATE', 'admin', 'Assignment 1 created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 2, 'CREATE', 'admin', 'Assignment 2 created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 3, 'CREATE', 'admin', 'Assignment 3 created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 3, 'CREATE', 'admin', 'Employee 3 onboarded');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 3, 'CREATE', 'admin', 'HR dept created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 4, 'CREATE', 'admin', 'Employee 4 onboarded');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 4, 'CREATE', 'admin', 'Sales dept created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 5, 'CREATE', 'admin', 'Research dept created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 1, 'UPDATE', 'admin', 'Salary increase');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Status update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 1, 'UPDATE', 'admin', 'Task completed');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 2, 'UPDATE', 'admin', 'Role change');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'UPDATE', 'admin', 'Timeline extended');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 2, 'UPDATE', 'admin', 'Priority changed');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 2, 'UPDATE', 'admin', 'Role updated');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 3, 'UPDATE', 'admin', 'Transfer to different department');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Added manager');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 1, 'UPDATE', 'admin', 'Budget reallocation');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'UPDATE', 'admin', 'Budget approved');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 4, 'UPDATE', 'admin', 'Title change');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 2, 'UPDATE', 'admin', 'New location update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Deadline approaching alert');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 3, 'UPDATE', 'admin', 'Hours updated');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 1, 'UPDATE', 'admin', 'Security clearance update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 3, 'UPDATE', 'admin', 'Internal restructure');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'UPDATE', 'admin', 'Stakeholder notification');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 3, 'UPDATE', 'admin', 'Project role expansion');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 2, 'UPDATE', 'admin', 'Performance review added');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 4, 'UPDATE', 'admin', 'Q4 Strategy update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Final review completed');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 1, 'UPDATE', 'admin', 'Task archived');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 3, 'UPDATE', 'admin', 'Access rights adjusted');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 5, 'UPDATE', 'admin', 'Research budget confirmed');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'UPDATE', 'admin', 'Milestone achieved');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 1, 'UPDATE', 'admin', 'Assignment status finalized');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 4, 'UPDATE', 'admin', 'Review status archived');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 1, 'UPDATE', 'admin', 'Audit cycle complete');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Closure procedures started');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 2, 'UPDATE', 'admin', 'Resolution status updated');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 2, 'UPDATE', 'admin', 'Work location sync');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 2, 'UPDATE', 'admin', 'Operating hours adjusted');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'UPDATE', 'admin', 'Phase 2 planning');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 2, 'UPDATE', 'admin', 'Resource allocation audit');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 3, 'UPDATE', 'admin', 'Employment status verified');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 3, 'UPDATE', 'admin', 'Compliance check passed');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Resource release request');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 3, 'UPDATE', 'admin', 'Validation required');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 1, 'UPDATE', 'admin', 'Personal contact update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 4, 'UPDATE', 'admin', 'Regional manager update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 2, 'UPDATE', 'admin', 'Dependency map created');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_assignments', 3, 'UPDATE', 'admin', 'Contract renewal logged');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('employees', 4, 'UPDATE', 'admin', 'License validation check');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('departments', 5, 'UPDATE', 'admin', 'Laboratory equipment registry update');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'UPDATE', 'admin', 'Final sign off');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by, details) VALUES ('project_tasks', 1, 'UPDATE', 'admin', 'Archive verification')