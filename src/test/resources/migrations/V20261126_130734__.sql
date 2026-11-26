DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;
CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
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
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    category VARCHAR(100)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;
INSERT INTO departments (name, office_location, budget_code) VALUES ('Engineering', 'Floor 1', 1001);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Human Resources', 'Floor 2', 1002);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Marketing', 'Floor 3', 1003);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, description, priority_level) VALUES ('Database Migration', 'Migrate to Postgres 16', 1);
INSERT INTO projects (title, description, priority_level) VALUES ('UI Overhaul', 'Update frontend components', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Import', 2, 40);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Contributor');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE projects SET progress_percentage = 50 WHERE id = 2;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000);
INSERT INTO projects (title, description, priority_level) VALUES ('HR Portal', 'New employee benefits platform', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Compliance review', 3, 15);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 3, 'Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 4, 'Support');
INSERT INTO departments (name, office_location, budget_code) VALUES ('Finance', 'Floor 4', 1004);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Legal', 'Floor 5', 1005);
UPDATE employees SET job_title = 'Senior Developer' WHERE id = 1;
UPDATE employees SET job_title = 'Junior Developer' WHERE id = 2;
UPDATE employees SET job_title = 'HR Specialist' WHERE id = 3;
UPDATE employees SET job_title = 'Marketing Analyst' WHERE id = 4;
UPDATE project_tasks SET priority = 'High' WHERE estimated_hours > 30;
UPDATE project_tasks SET priority = 'Medium' WHERE estimated_hours BETWEEN 10 AND 30;
UPDATE project_tasks SET priority = 'Low' WHERE estimated_hours < 10;
INSERT INTO projects (title, description, priority_level) VALUES ('Tax Filing 2024', 'Annual fiscal task', 1);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 4, 'Consultant');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Auditing', 4, 100);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Operations', 'Basement', 1006);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Adams', 'eve@company.com', 6, 60000);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 5, 'Assistant');
UPDATE projects SET tags = ARRAY['finance', 'annual', 'urgent'] WHERE id = 4;
UPDATE projects SET tags = ARRAY['internal', 'infra'] WHERE id = 1;
UPDATE projects SET tags = ARRAY['client-facing', 'ui'] WHERE id = 2;
UPDATE projects SET tags = ARRAY['hr', 'internal'] WHERE id = 3;
UPDATE departments SET region = 'North America' WHERE id IN (1, 2, 3);
UPDATE departments SET region = 'Europe' WHERE id IN (4, 5);
UPDATE departments SET region = 'Global' WHERE id = 6;
UPDATE employees SET is_active = true WHERE salary > 50000;
UPDATE employees SET is_active = false WHERE salary <= 50000;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank@company.com', 4, 90000);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (4, 6, 'Lead Auditor');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Reporting', 6, 50);
GRANT manager_role TO dev_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT INSERT, UPDATE ON project_tasks TO dev_user;
COMMIT;