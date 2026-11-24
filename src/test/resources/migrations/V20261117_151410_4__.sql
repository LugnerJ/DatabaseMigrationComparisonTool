DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    office_location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_type TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES employee_details(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    primary key (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT manager_role TO project_manager;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO employee_details (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, budget, status) VALUES ('Cloud Migration', 500000, 'active');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor Database', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup CI/CD', 2, 2);
ALTER TABLE employee_details ADD COLUMN social_security_number TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location TEXT;
INSERT INTO departments (name, code, budget_allocation) VALUES ('HR', 'HRM', 200000);
INSERT INTO departments (name, code, budget_allocation) VALUES ('Sales', 'SLS', 300000);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary) VALUES ('Dana', 'White', 'dana@company.com', 3, 65000);
UPDATE employee_details SET role_type = 'Lead' WHERE id = 1;
UPDATE employee_details SET role_type = 'Junior' WHERE id = 2;
UPDATE employee_details SET role_type = 'Mid' WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_tasks RENAME COLUMN title TO task_title;
ALTER TABLE project_tasks RENAME COLUMN description TO task_description;
ALTER TABLE employee_details RENAME COLUMN is_active TO status_active;