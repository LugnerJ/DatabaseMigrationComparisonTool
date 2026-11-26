DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT manager_role TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;

ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Austin', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 200000);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-15', 105000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 2, '2019-07-20', 88000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Emily', 'Davis', 'edavis@corp.com', 3, '2022-02-10', 75000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Michael', 'Wilson', 'mwilson@corp.com', 4, '2018-11-05', 92000, 'Active');

INSERT INTO projects (proj_name, description, start_date, end_date, manager_id, priority) VALUES ('Cloud Migration', 'Migrate on-premise to AWS', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (proj_name, description, start_date, end_date, manager_id, priority) VALUES ('Brand Refresh', 'New company logos and site', '2023-04-01', '2023-09-01', 3, 2);
INSERT INTO projects (proj_name, description, start_date, end_date, manager_id, priority) VALUES ('HR Portal', 'Internal employee portal', '2023-06-01', '2023-11-01', 4, 3);
INSERT INTO projects (proj_name, description, start_date, end_date, manager_id, priority) VALUES ('Sales Automation', 'CRM Integration', '2023-02-01', '2023-08-01', 5, 1);
INSERT INTO projects (proj_name, description, start_date, end_date, manager_id, priority) VALUES ('Database Upgrade', 'Upgrade to PG 16', '2023-09-01', '2024-03-01', 2, 1);

INSERT INTO project_tasks (proj_id, task_name, task_description, estimated_hours, actual_hours, assigned_to, status) VALUES (1, 'Requirement Analysis', 'Analyze cloud requirements', 40, 35, 1, 'Completed');
INSERT INTO project_tasks (proj_id, task_name, task_description, estimated_hours, actual_hours, assigned_to, status) VALUES (1, 'Infrastructure Setup', 'Configure VPC', 80, 0, 2, 'In Progress');
INSERT INTO project_tasks (proj_id, task_name, task_description, estimated_hours, actual_hours, assigned_to, status) VALUES (2, 'Design Draft', 'Create initial brand assets', 60, 50, 3, 'Completed');
INSERT INTO project_tasks (proj_id, task_name, task_description, estimated_hours, actual_hours, assigned_to, status) VALUES (3, 'Auth Implementation', 'Integrate LDAP', 40, 0, 4, 'Pending');
INSERT INTO project_tasks (proj_id, task_name, task_description, estimated_hours, actual_hours, assigned_to, status) VALUES (5, 'Backup Validation', 'Verify existing backups', 20, 10, 2, 'Completed');

INSERT INTO project_assignments (proj_id, emp_id, role, assigned_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_assignments (proj_id, emp_id, role, assigned_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_assignments (proj_id, emp_id, role, assigned_date) VALUES (2, 3, 'Manager', '2023-04-01');
INSERT INTO project_assignments (proj_id, emp_id, role, assigned_date) VALUES (3, 4, 'Designer', '2023-06-01');
INSERT INTO project_assignments (proj_id, emp_id, role, assigned_date) VALUES (5, 2, 'Lead', '2023-09-01');