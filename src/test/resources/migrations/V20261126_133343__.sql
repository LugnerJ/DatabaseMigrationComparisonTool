DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    description TEXT,
    resource_allocation NUMERIC(10, 2),
    notes TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_details TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Berlin');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 70000.00, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2019-11-05', 65000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 1, '2022-07-10', 105000.00, 'Senior Architect');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Edward', 'Norton', 'edward@company.com', 4, '2023-01-20', 85000.00, 'Financial Analyst');

INSERT INTO projects (project_name, manager_id, start_date, end_date, priority, status) VALUES ('Cloud Migration', 1, '2023-05-01', '2024-05-01', 1, 'In Progress');
INSERT INTO projects (project_name, manager_id, start_date, end_date, priority, status) VALUES ('Market Expansion', 2, '2023-06-01', '2024-06-01', 2, 'Planned');
INSERT INTO projects (project_name, manager_id, start_date, end_date, priority, status) VALUES ('Budget Review', 5, '2023-09-01', '2023-12-31', 1, 'Active');

INSERT INTO project_details (project_id, description, resource_allocation, notes) VALUES (1, 'Migrating on-premise servers to cloud', 150000.00, 'Requires high security compliance');
INSERT INTO project_details (project_id, description, resource_allocation, notes) VALUES (2, 'Launching campaigns in new territories', 80000.00, 'Targeting EU markets');
INSERT INTO project_details (project_id, description, resource_allocation, notes) VALUES (3, 'Reviewing annual company spending', 20000.00, 'Quarterly audit process');

INSERT INTO project_milestones (project_id, milestone_name, deadline, completed) VALUES (1, 'Assessment', '2023-07-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, deadline, completed) VALUES (1, 'Design', '2023-09-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, deadline, completed) VALUES (2, 'Strategy Approval', '2023-08-01', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, deadline, completed) VALUES (3, 'Data Collection', '2023-10-01', FALSE);

INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 500);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (4, 1, 'Technical Lead', 400);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 2, 'Coordinator', 300);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (5, 3, 'Analyst', 150);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_details ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);