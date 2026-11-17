DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Building C', 150000);
INSERT INTO departments (department_name, location, budget) VALUES ('Finance', 'Building A', 300000);
INSERT INTO departments (department_name, location, budget) VALUES ('Operations', 'Building B', 400000);

INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 'Software Architect', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 'Marketing Manager', 2);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 95000, 'Director', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('David', 'Davis', 'david@company.com', 60000, 'HR Specialist', 3);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Eve', 'Evans', 'eve@company.com', 70000, 'Financial Analyst', 4);

INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('Cloud Migration', '2023-01-01', 100000, 1);
INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('Market Expansion', '2023-03-15', 50000, 2);
INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('System Audit', '2023-06-01', 25000, 3);
INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('Employee Portal', '2023-08-10', 40000, 4);
INSERT INTO projects (project_name, start_date, budget_allocated, manager_id) VALUES ('Quarterly Report', '2023-09-01', 15000, 5);

INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Setup DB', 1, 'Completed', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Migrate Schema', 2, 'In Progress', '2023-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Campaign Plan', 1, 'Pending', '2023-04-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (3, 'Security Review', 1, 'Pending', '2023-07-01', 3);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (4, 'UI Mockups', 2, 'Pending', '2023-09-01', 4);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;

COMMENT ON TABLE employees IS 'Table containing personnel details';
COMMENT ON TABLE departments IS 'Organizational unit structure';
COMMENT ON TABLE projects IS 'List of active and historical projects';
COMMENT ON TABLE project_members IS 'Mapping of employees to their projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks within a project scope';

-- Final verification placeholders
SELECT count(*) FROM employees;
SELECT count(*) FROM departments;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_members;
SELECT count(*) FROM project_tasks;