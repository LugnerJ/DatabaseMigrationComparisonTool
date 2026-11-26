DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT developer_role TO developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON employees TO developer_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building B');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha', 'Planning', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta', 'Active', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Design DB Schema', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup CI/CD', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Market Research', 40);

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET notes = 'Priority Task' WHERE priority_score > 8;

INSERT INTO project_members (project_id, employee_id, role_description) SELECT p.project_id, e.employee_id, 'Developer' FROM projects p, employees e LIMIT 5;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, changed_by) VALUES ('projects', 'UPDATE', 'admin');

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;