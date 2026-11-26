DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_meta (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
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
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    phase VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('HR', 'LON', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 95000);
INSERT INTO projects (title, manager_id, phase) VALUES ('Migration Alpha', 1, 'Planning');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Import', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Auth', 30);
INSERT INTO company_meta (key_name, key_value) VALUES ('VERSION', '1.0.0');
INSERT INTO company_meta (key_name, key_value) VALUES ('ENV', 'PRODUCTION');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN environment_scope VARCHAR(50);

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Developer');

UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET phase = 'Executing' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';
UPDATE company_meta SET key_value = '1.0.1' WHERE key_name = 'VERSION';

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM company_meta;
SELECT * FROM project_members;