DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    role VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(id),
    tags VARCHAR(255)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    percentage_allocation INTEGER,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN configuration_string TEXT;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_log TEXT;
ALTER TABLE project_assignments ADD COLUMN tracking_identifier VARCHAR(50);
INSERT INTO departments (name, code, internal_code) VALUES ('Engineering', 'ENG', 'ENG-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Marketing', 'MKT', 'MKT-001');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-01', 90000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', '2021-05-15', 95000, 'Lead');
INSERT INTO projects (department_id, name, start_date, status, budget_allocated, project_lead_id) VALUES (1, 'Migration V1', '2023-01-01', 'Active', 50000, 2);
INSERT INTO tasks (project_id, assigned_to, title, description, status, severity_score) VALUES (1, 1, 'Setup DB', 'Initialize Postgres tables', 'In Progress', 5);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_internal) VALUES (1, 2, 'Initial review of migration scripts', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, percentage_allocation) VALUES (1, 1, 'Contributor', 100);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, percentage_allocation) VALUES (1, 2, 'Leader', 100);
UPDATE departments SET description = 'All software engineering operations' WHERE code = 'ENG';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'j.doe@company.com';
UPDATE projects SET configuration_string = '{"env": "prod", "retry": true}' WHERE name = 'Migration V1';
UPDATE tasks SET actual_hours = 10 WHERE title = 'Setup DB';
UPDATE task_comments SET revision_count = 1 WHERE id = 1;
UPDATE project_assignments SET tracking_identifier = 'PROJ-1-ASG-1' WHERE project_id = 1 AND employee_id = 1;
UPDATE departments SET budget = 1000000.00 WHERE code = 'ENG';
UPDATE employees SET salary = 92000 WHERE email = 'j.doe@company.com';
UPDATE projects SET status = 'Completed' WHERE name = 'Migration V1';
UPDATE tasks SET status = 'Done' WHERE title = 'Setup DB';
UPDATE task_comments SET metadata_log = 'Updated status to done' WHERE id = 1;
UPDATE project_assignments SET percentage_allocation = 50 WHERE project_id = 1 AND employee_id = 1;
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';
UPDATE employees SET office_location = 'Building A' WHERE email = 'j.smith@company.com';
UPDATE projects SET tags = 'cloud, database, migration' WHERE name = 'Migration V1';
UPDATE tasks SET complexity_level = 3 WHERE title = 'Setup DB';
UPDATE task_comments SET comment_text = 'Approved' WHERE id = 1;
UPDATE project_assignments SET tracking_identifier = 'PROJ-1-ASG-2' WHERE project_id = 1 AND employee_id = 2;