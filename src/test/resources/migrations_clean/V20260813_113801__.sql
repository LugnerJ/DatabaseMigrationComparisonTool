DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT,
    years_experience INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 200000.00);

INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);

INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Employee Retention', '2023-06-01', 2);

INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (1, 'Setup VPC', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (1, 'Configure Load Balancer', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (2, 'Draft Survey', 1, 'Completed', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (2, 'Analyze Results', 2, 'Pending', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN internal_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE projects SET progress_pct = 50 WHERE project_id = 1;
UPDATE projects SET progress_pct = 20 WHERE project_id = 2;
UPDATE employees SET middle_name = 'A' WHERE emp_id = 1;
UPDATE employees SET middle_name = 'B' WHERE emp_id = 2;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (action_type, user_name) VALUES ('MIGRATION_COMPLETED', 'admin');
INSERT INTO audit_log (action_type, user_name) VALUES ('USER_CREATION', 'admin');
INSERT INTO audit_log (action_type, user_name) VALUES ('TABLE_CREATION', 'admin');
INSERT INTO audit_log (action_type, user_name) VALUES ('SCHEMA_EXTENSION', 'admin');
INSERT INTO audit_log (action_type, user_name) VALUES ('PERMISSION_ASSIGNMENT', 'admin');