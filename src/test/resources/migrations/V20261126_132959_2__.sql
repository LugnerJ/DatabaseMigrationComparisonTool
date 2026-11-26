DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS service_user;
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_of_experience INTEGER,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT ON audit_logs TO service_user;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', 92000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', 78000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Diana', 'Evans', 'diana@company.com', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Edward', 'Foster', 'edward@company.com', 72000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (6, 'Fiona', 'Green', 'fiona@company.com', 88000);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (10, 'Engineering', 'Building A', 500000, 2);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (20, 'Marketing', 'Building B', 300000, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 10, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (102, 'New Brand Launch', '2023-06-01', '2024-06-01', 20, 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (1, 101, 'Setup AWS Infrastructure', 1, '2023-03-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (2, 101, 'Migrate Database', 1, '2023-05-01', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (3, 102, 'Market Research', 2, '2023-08-01', 5);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (4, 102, 'Logo Design', 3, '2023-09-01', 6);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id INTEGER;
INSERT INTO audit_logs (event_type, table_name, record_id, actor) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, actor) VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, actor) VALUES ('INSERT', 'employees', 3, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, actor) VALUES ('INSERT', 'employees', 4, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, actor) VALUES ('INSERT', 'employees', 5, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, actor) VALUES ('INSERT', 'employees', 6, 'admin');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'Active' WHERE project_name LIKE '%Cloud%';
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
UPDATE employee_profiles SET years_of_experience = 5 WHERE profile_id IS NULL;
UPDATE project_tasks SET priority = 1 WHERE priority > 3;
UPDATE audit_logs SET actor = 'system_admin' WHERE actor = 'admin';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN event_type SET NOT NULL;
ALTER TABLE employee_profiles ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE departments ALTER COLUMN location SET NOT NULL;
ALTER TABLE employee_profiles ALTER COLUMN profile_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN log_id SET DEFAULT nextval('audit_logs_log_id_seq');
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE audit_logs ALTER COLUMN change_timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employee_profiles ALTER COLUMN years_of_experience SET DEFAULT 0;
ALTER TABLE employees RENAME TO staff_records;
ALTER TABLE staff_records RENAME TO employees;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME COLUMN status TO state;
ALTER TABLE departments RENAME COLUMN location TO site;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_on;
ALTER TABLE project_tasks RENAME COLUMN priority TO importance;
ALTER TABLE projects RENAME COLUMN start_date TO begins_at;
ALTER TABLE projects RENAME COLUMN end_date TO finishes_at;
ALTER TABLE employee_profiles RENAME COLUMN bio TO biography;
ALTER TABLE employee_profiles RENAME COLUMN skills TO technical_set;
ALTER TABLE audit_logs RENAME COLUMN actor TO processed_by;
ALTER TABLE audit_logs RENAME COLUMN change_timestamp TO occurred_at;
ALTER TABLE projects RENAME COLUMN dept_id TO department_id;
ALTER TABLE project_tasks RENAME COLUMN project_id TO belongs_to_project;
ALTER TABLE project_tasks RENAME COLUMN assigned_to TO worker_id;
ALTER TABLE project_members RENAME COLUMN employee_id TO member_id;
ALTER TABLE project_members RENAME COLUMN assigned_at TO joined_on;
ALTER TABLE projects RENAME COLUMN title TO name;
ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE employees RENAME COLUMN given_name TO first_name;
ALTER TABLE employees RENAME COLUMN family_name TO last_name;
ALTER TABLE employees RENAME COLUMN contact_email TO email;
ALTER TABLE employees RENAME COLUMN joined_on TO hire_date;
ALTER TABLE project_tasks RENAME COLUMN description TO task_description;
ALTER TABLE project_tasks RENAME COLUMN importance TO priority;
ALTER TABLE projects RENAME COLUMN begins_at TO start_date;
ALTER TABLE projects RENAME COLUMN finishes_at TO end_date;
ALTER TABLE employee_profiles RENAME COLUMN biography TO bio;
ALTER TABLE employee_profiles RENAME COLUMN technical_set TO skills;
ALTER TABLE audit_logs RENAME COLUMN processed_by TO actor;
ALTER TABLE audit_logs RENAME COLUMN occurred_at TO change_timestamp;
ALTER TABLE projects RENAME COLUMN department_id TO dept_id;
ALTER TABLE project_tasks RENAME COLUMN belongs_to_project TO project_id;
ALTER TABLE project_tasks RENAME COLUMN worker_id TO assigned_to;
ALTER TABLE project_members RENAME COLUMN member_id TO employee_id;
ALTER TABLE project_members RENAME COLUMN joined_on TO assigned_at;
ALTER TABLE projects RENAME COLUMN state TO status;
ALTER TABLE departments RENAME COLUMN site TO location;
ALTER TABLE projects RENAME COLUMN name TO project_name