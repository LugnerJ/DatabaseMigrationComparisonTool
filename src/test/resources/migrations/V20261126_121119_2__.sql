DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT manager_role TO dev_user_01;
GRANT analyst_role TO dev_user_02;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 2000000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000, 1);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Cloud Migration', 'Migrate on-premise servers to cloud', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Campaign Alpha', 'Market research for new product', '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks (project_id, task_name, status, priority, deadline) VALUES (1, 'Inventory Analysis', 'Completed', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, status, priority, deadline) VALUES (1, 'Infrastructure Setup', 'In Progress', 1, '2023-05-15 17:00:00');
INSERT INTO project_tasks (project_id, task_name, status, priority, deadline) VALUES (2, 'Ad Copywriting', 'Pending', 2, '2023-07-01 12:00:00');
INSERT INTO project_assignments (employee_id, task_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, task_id, role_assigned) VALUES (2, 2, 'System Architect');
INSERT INTO project_assignments (employee_id, task_id, role_assigned) VALUES (1, 3, 'Content Strategist');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(600);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role_assigned TYPE VARCHAR(150);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation NUMERIC(10,2);
ALTER TABLE departments ALTER COLUMN budget SET DATA TYPE NUMERIC(20,2);
ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(2000);
ALTER TABLE project_tasks ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN title TO project_title;
ALTER TABLE project_tasks RENAME COLUMN status TO task_status;
ALTER TABLE project_assignments RENAME COLUMN role_assigned TO job_role;