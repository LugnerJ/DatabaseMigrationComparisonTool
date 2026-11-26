DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    difficulty_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_logged INTEGER DEFAULT 0,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT viewer_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 1000000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Boston', 3000000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 2500000);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000, 'Team Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, 80000, 'Marketer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Brown', 'bob.b@example.com', 3, 70000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 4, 90000, 'Accountant');

INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Migration Alpha', 'Database Migration Project', '2023-01-01', 1, 50000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('UX Overhaul', 'Updating frontend components', '2023-02-01', 2, 75000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Data Analytics', 'Improving dashboard insights', '2023-03-01', 1, 100000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Security Audit', 'Reviewing system permissions', '2023-04-01', 3, 25000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Internal Training', 'Company wide workshop', '2023-05-01', 4, 10000);

INSERT INTO project_tasks (project_id, title, status, difficulty_level, estimated_hours) VALUES (1, 'Schema Design', 'Completed', 3, 40);
INSERT INTO project_tasks (project_id, title, status, difficulty_level, estimated_hours) VALUES (1, 'Data Migration', 'In Progress', 5, 80);
INSERT INTO project_tasks (project_id, title, status, difficulty_level, estimated_hours) VALUES (2, 'Style Guide', 'Pending', 2, 20);
INSERT INTO project_tasks (project_id, title, status, difficulty_level, estimated_hours) VALUES (3, 'API Integration', 'Pending', 4, 60);
INSERT INTO project_tasks (project_id, title, status, difficulty_level, estimated_hours) VALUES (4, 'Access Review', 'Completed', 2, 15);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (1, 1, 'Lead Architect', 35);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (1, 2, 'Reviewer', 10);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (2, 3, 'Content Writer', 5);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (3, 1, 'Data Specialist', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (4, 4, 'Auditor', 12);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET is_completed = TRUE WHERE project_id = 4;
UPDATE projects SET project_lead_email = 'manager1@example.com' WHERE project_id = 1;
UPDATE projects SET project_lead_email = 'manager2@example.com' WHERE project_id = 2;
UPDATE projects SET project_lead_email = 'manager3@example.com' WHERE project_id = 3;
UPDATE projects SET project_lead_email = 'manager4@example.com' WHERE project_id = 4;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'FIN-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'SAL-05' WHERE department_id = 5;

DELETE FROM project_assignments WHERE hours_logged = 0;
DELETE FROM project_tasks WHERE status = 'Archived';
DELETE FROM employees WHERE status = 'Terminated';

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Frank', 'Wilson', 'frank.w@example.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Grace', 'Taylor', 'grace.t@example.com', 2, 78000, 'Designer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Hank', 'Anderson', 'hank.a@example.com', 3, 65000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Ivy', 'Thomas', 'ivy.t@example.com', 4, 92000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jack', 'White', 'jack.w@example.com', 5, 75000, 'Sales Rep');

UPDATE employees SET is_active = FALSE WHERE employee_id > 8;

INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Global Expansion', 'Entering new markets', '2023-06-01', 2, 200000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('App Maintenance', 'Bug fixes', '2023-07-01', 1, 30000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Server Migration', 'Upgrading hardware', '2023-08-01', 2, 45000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Q3 Report', 'Financial report', '2023-09-01', 4, 5000);
INSERT INTO projects (project_name, description, start_date, priority, budget_allocated) VALUES ('Office Redesign', 'Updating workspaces', '2023-10-01', 5, 50000);

UPDATE project_tasks SET status = 'In Progress' WHERE difficulty_level > 3;
UPDATE project_tasks SET status = 'Completed' WHERE difficulty_level < 2;

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (6, 6, 'Lead', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (7, 7, 'Support', 25);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (8, 8, 'Technician', 60);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (9, 9, 'Clerk', 5);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged) VALUES (10, 10, 'Manager', 10);