DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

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
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

GRANT developer_role TO junior_dev;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('HR Portal', '2023-03-01', '2023-09-01', 2, 'Planning');

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Setup VPC', 'Configure AWS VPC infrastructure', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Data Sync', 'Synchronize database records', 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Design UI', 'Create initial design wireframes', 1, '2023-04-01 17:00:00');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Consultant');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, 70000);
INSERT INTO projects (project_name, start_date, end_date, priority, status, internal_code) VALUES ('New Market Entry', '2023-06-01', '2024-06-01', 3, 'Draft', 'MKT-2023');

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Draft';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Performance Tuning', 'Optimize database query execution', 1, '2023-06-01 12:00:00');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Review requirements', 'Ensure all HR policies are mapped', 2, '2023-06-15 12:00:00');

UPDATE projects SET priority = 1 WHERE project_id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Project Manager');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'update');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'insert');

ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Legacy Cleanup', 'Remove deprecated code modules', 2, '2023-07-01 09:00:00');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Lead');