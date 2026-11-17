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
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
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

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 75000);
INSERT INTO projects (title, description, status) VALUES ('Database Migration', 'Migrate legacy data to PostgreSQL 16', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup old DB', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data migration script', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Validation testing', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);

UPDATE departments SET department_head = 'Alice Johnson' WHERE name = 'Engineering';
UPDATE departments SET department_head = 'Bob Wilson' WHERE name = 'Marketing';
UPDATE projects SET priority_level = 1, budget_estimate = 10000.00 WHERE title = 'Database Migration';
UPDATE project_tasks SET category = 'DevOps', estimated_hours = 10 WHERE task_name = 'Backup old DB';
UPDATE project_tasks SET category = 'Architecture', estimated_hours = 20 WHERE task_name = 'Schema design';
UPDATE project_tasks SET category = 'Coding', estimated_hours = 40 WHERE task_name = 'Data migration script';
UPDATE project_tasks SET category = 'QA', estimated_hours = 15 WHERE task_name = 'Validation testing';

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.b@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana.p@example.com', 2, 72000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Evan', 'Wright', 'evan.w@example.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Fiona', 'Glenanne', 'fiona.g@example.com', 2, 69000);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Cloud Deployment', 'Moving infrastructure to AWS', 'Planned', 2);

-- Finalizing infrastructure
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;