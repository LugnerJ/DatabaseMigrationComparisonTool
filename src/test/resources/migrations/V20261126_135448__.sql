DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ-01',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 0,
    progress_percentage INTEGER DEFAULT 0,
    due_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, location_code) VALUES ('Engineering', 'B-01'), ('Marketing', 'C-02'), ('Human Resources', 'A-03'), ('Finance', 'D-04'), ('Research', 'E-05');

INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15'), ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-20'), ('Charlie', 'Brown', 'charlie@company.com', 1, '2022-05-10');

INSERT INTO projects (title, description, budget, start_date, end_date) VALUES ('Cloud Migration', 'Migrate on-premise servers to cloud', 50000.00, '2023-01-01', '2023-12-31'), ('Market Expansion', 'Expand services to new regions', 75000.00, '2023-06-01', '2024-06-01');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect'), (1, 3, 'Developer'), (2, 2, 'Manager');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, progress_percentage) VALUES (1, 1, 'Analyze existing architecture', 1, 100), (1, 3, 'Create terraform scripts', 2, 80), (2, 2, 'Conduct market research', 3, 50);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);

INSERT INTO departments (name, location_code, internal_code) VALUES ('Legal', 'F-06', 'LG-001'), ('Sales', 'G-07', 'SL-002'), ('Product', 'H-08', 'PD-003'), ('Operations', 'I-09', 'OP-004'), ('Logistics', 'J-10', 'LG-005');

INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, middle_name) VALUES ('David', 'Wilson', 'david@company.com', 3, '2023-07-01', 'J'), ('Eve', 'Davis', 'eve@company.com', 4, '2023-08-01', 'Marie'), ('Frank', 'Miller', 'frank@company.com', 5, '2023-09-01', 'Lee');

INSERT INTO projects (title, description, budget, start_date, end_date, priority_level) VALUES ('Global Supply Chain', 'Optimize supply chain across continents', 120000.00, '2024-01-01', '2025-01-01', 'HIGH'), ('Internal Audit', 'Perform annual audit', 10000.00, '2024-02-01', '2024-03-01', 'MEDIUM');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, progress_percentage, estimated_hours) VALUES (3, 4, 'Draft supply contracts', 1, 20, 160), (4, 5, 'Verify ledger entries', 2, 10, 80);

INSERT INTO project_members (project_id, employee_id, role_name, security_clearance) VALUES (3, 4, 'Contract Specialist', 'L3'), (4, 5, 'Auditor', 'L4');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, location_code, internal_code, manager_id) VALUES ('Development', 'K-11', 'DV-006', 1), ('Design', 'L-12', 'DS-007', 2);

INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, middle_name, phone_number) VALUES ('Grace', 'Taylor', 'grace@company.com', 6, '2023-10-01', 'Ann', '555-0101'), ('Henry', 'Anderson', 'henry@company.com', 7, '2023-11-01', 'Paul', '555-0102');

INSERT INTO projects (title, description, budget, start_date, end_date, priority_level, category) VALUES ('Redesign UI', 'Modernize the interface', 40000.00, '2024-03-01', '2024-09-01', 'MEDIUM', 'UI/UX'), ('Database Optimization', 'Increase query speed', 30000.00, '2024-04-01', '2024-08-01', 'HIGH', 'IT');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, progress_percentage, estimated_hours, task_type) VALUES (5, 6, 'Wireframing', 1, 30, 40, 'Design'), (6, 1, 'Index optimization', 2, 10, 60, 'DBA');

INSERT INTO project_members (project_id, employee_id, role_name, security_clearance, active_status) VALUES (5, 6, 'Lead Designer', 'L2', TRUE), (6, 1, 'Database Admin', 'L3', TRUE);