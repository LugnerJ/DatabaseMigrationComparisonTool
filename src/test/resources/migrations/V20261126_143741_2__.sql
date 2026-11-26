DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);

INSERT INTO projects (title, status, manager_id) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO projects (title, status, manager_id) VALUES ('Cloud Transition', 'Planned', 2);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Server Setup', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Security Audit', 3, 10);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;

INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building B');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 80000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'White', 'bob.w@corp.com', 75000);

INSERT INTO projects (title, status, archived) VALUES ('Q4 Review', 'Pending', FALSE);
INSERT INTO projects (title, status, archived) VALUES ('Client Onboarding', 'Active', FALSE);

UPDATE projects SET priority_level = 1 WHERE status = 'In Progress';
UPDATE projects SET priority_level = 2 WHERE status = 'Planned';
UPDATE projects SET priority_level = 3 WHERE status = 'Pending';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Financial Reporting', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Training Session', 2);

-- Finalizing structural integrity
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;