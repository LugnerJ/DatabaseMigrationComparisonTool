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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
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
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INTEGER DEFAULT 1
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 3000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-08-10', 70000, 2);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Employee Portal', 'New HR portal implementation', '2023-06-01', '2024-06-01', 3, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, priority) VALUES (1, 'Requirement Analysis', 1, '2023-02-01', TRUE, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, priority) VALUES (1, 'Database Schema Design', 2, '2023-03-01', FALSE, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, priority) VALUES (1, 'Cloud Infrastructure Setup', 1, '2023-04-01', FALSE, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';

UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@corp.com';

UPDATE projects SET budget_estimate = 500000.00 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_estimate = 150000.00 WHERE title = 'Employee Portal';

UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Requirement Analysis';
UPDATE project_tasks SET estimated_hours = 120 WHERE task_name = 'Database Schema Design';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Cloud Infrastructure Setup';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_on;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_title;

ALTER TABLE employees ALTER COLUMN joined_on TYPE TIMESTAMP USING joined_on::TIMESTAMP;
ALTER TABLE projects ALTER COLUMN start_date TYPE TIMESTAMP USING start_date::TIMESTAMP;
ALTER TABLE projects ALTER COLUMN end_date TYPE TIMESTAMP USING end_date::TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN due_date TYPE TIMESTAMP USING due_date::TIMESTAMP;

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE projects SET priority_level = 1;
UPDATE departments SET active_status = TRUE;

ALTER TABLE projects ALTER COLUMN priority_level SET NOT NULL;
ALTER TABLE departments ALTER COLUMN active_status SET NOT NULL;

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    created_by VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key, value) VALUES ('max_connections', '100');
INSERT INTO system_settings (key, value) VALUES ('version', '1.0.0');

COMMIT;