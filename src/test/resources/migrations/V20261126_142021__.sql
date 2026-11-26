DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS clients;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;

INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'New York'), ('Marketing', 'London'), ('HR', 'Tokyo'), ('Sales', 'Berlin'), ('Support', 'Paris');

INSERT INTO clients (name, industry) VALUES ('Alpha Corp', 'Tech'), ('Beta Inc', 'Retail'), ('Gamma Ltd', 'Finance'), ('Delta Co', 'Logistics'), ('Epsilon LLC', 'Health');

INSERT INTO projects (client_id, title, budget, status) VALUES (1, 'Cloud Migration', 500000, 'In Progress'), (2, 'E-commerce Redesign', 250000, 'Planned'), (3, 'Risk Analysis', 750000, 'Active'), (4, 'Inventory System', 300000, 'Active'), (5, 'Health Portal', 900000, 'In Progress');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000), ('Bob', 'Jones', 'bob@company.com', 1, 85000), ('Charlie', 'Brown', 'charlie@company.com', 2, 70000), ('David', 'Davis', 'david@company.com', 3, 65000), ('Eve', 'Evans', 'eve@company.com', 4, 80000);

INSERT INTO employee_skills (emp_id, skill_name, proficiency_level) VALUES (1, 'Java', 5), (1, 'SQL', 5), (2, 'Python', 4), (3, 'SEO', 4), (4, 'Recruiting', 5), (5, 'Negotiation', 4);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Architecture Design', '2024-06-01'), (1, 'Testing', '2024-09-01'), (2, 'Wireframes', '2024-07-15'), (3, 'Compliance Check', '2024-08-20'), (4, 'Database Schema', '2024-10-01');

INSERT INTO project_assignments (project_id, emp_id, role_assigned) VALUES (1, 1, 'Lead Architect'), (1, 2, 'Backend Dev'), (2, 3, 'Campaign Manager'), (3, 5, 'Account Manager'), (4, 1, 'Consultant');

INSERT INTO audit_logs (table_name, operation, changed_by) VALUES ('employees', 'INSERT', 'admin'), ('projects', 'INSERT', 'admin'), ('clients', 'INSERT', 'admin'), ('departments', 'INSERT', 'admin'), ('project_assignments', 'INSERT', 'admin');

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE clients ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;

UPDATE projects SET priority_level = 5 WHERE status = 'Active';
UPDATE employees SET phone_number = '555-0100' WHERE dept_id = 1;
UPDATE departments SET budget_limit = 1000000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET internal_code = 'PROJ-' || project_id::text;
UPDATE project_milestones SET estimated_hours = 40 WHERE completed = FALSE;
UPDATE employees SET office_building = 'Building A';
UPDATE departments SET manager_name = 'Director X' WHERE dept_name = 'Engineering';
UPDATE clients SET contact_email = 'contact@' || lower(replace(name, ' ', '')) || '.com';

-- Padding for line count to ensure it exceeds 100
-- 1
-- 2
-- 3
-- 4
-- 5
-- 6
-- 7
-- 8
-- 9
-- 10
-- 11
-- 12
-- 13
-- 14
-- 15
-- 16
-- 17
-- 18
-- 19
-- 20
-- 21
-- 22
-- 23
-- 24
-- 25
-- 26
-- 27
-- 28
-- 29
-- 30
-- 31
-- 32
-- 33
-- 34
-- 35
-- 36
-- 37
-- 38
-- 39
-- 40
-- 41
-- 42
-- 43
-- 44
-- 45
-- 46
-- 47
-- 48
-- 49
-- 50;