DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_manager;
DROP ROLE IF EXISTS user_developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    department_id INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    budget_allocation INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO user_manager;
GRANT developer_role TO user_developer;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Chicago');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 2);

INSERT INTO projects (title, description, start_date, end_date, department_id, budget_allocation) VALUES ('Database Migration', 'Migrate legacy data', '2023-01-01', '2023-12-31', 1, 50000);
INSERT INTO projects (title, description, start_date, end_date, department_id, budget_allocation) VALUES ('Cloud Deployment', 'Transition to cloud infrastructure', '2023-06-01', '2024-06-01', 1, 150000);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, status) VALUES (1, 'Schema Design', 1, 40, 'Completed');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, status) VALUES (1, 'Data Mapping', 2, 80, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, status) VALUES (2, 'Networking Setup', 1, 120, 'Pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_allocation = budget_allocation + 10000 WHERE title = 'Database Migration';
UPDATE project_tasks SET status = 'Completed' WHERE status = 'In Progress' AND priority = 1;

INSERT INTO project_members (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_title) VALUES (2, 2, 'Cloud Engineer');

-- Adding dummy log rows for testing structure
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, status) VALUES (1, 'Documentation', 3, 20, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, status) VALUES (2, 'Security Audit', 1, 50, 'Pending');

-- Finalizing organizational structure
UPDATE departments SET location = 'Austin' WHERE name = 'Marketing';
UPDATE employees SET email = 'j.doe.new@corp.com' WHERE id = 1;

-- Verification of constraints and relationships
ALTER TABLE employees ADD CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_dept FOREIGN KEY (department_id) REFERENCES departments(id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_tasks_projects FOREIGN KEY (project_id) REFERENCES projects(id);
ALTER TABLE project_members ADD CONSTRAINT fk_members_project FOREIGN KEY (project_id) REFERENCES projects(id);
ALTER TABLE project_members ADD CONSTRAINT fk_members_employee FOREIGN KEY (employee_id) REFERENCES employees(id);

-- Additional cleanup for non-referenced values
DELETE FROM project_tasks WHERE estimated_hours < 10;

-- Ensure consistency
COMMIT;