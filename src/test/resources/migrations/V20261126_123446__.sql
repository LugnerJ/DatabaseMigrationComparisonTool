DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    complexity_score INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);

INSERT INTO projects (title, description, priority, status, client_name) VALUES ('Database Migration', 'Migrate to PG 16', 5, 'active', 'Internal');
INSERT INTO projects (title, description, priority, status, client_name) VALUES ('Frontend Redesign', 'Update UI components', 3, 'planned', 'External Inc');

INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (1, 'Schema Design', 20, 8);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (1, 'Data Import', 40, 9);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (2, 'CSS Updates', 15, 4);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'UI Designer');

INSERT INTO task_assignments (task_id, employee_id, hours_worked, completion_percentage) VALUES (1, 1, 18, 90);
INSERT INTO task_assignments (task_id, employee_id, hours_worked, completion_percentage) VALUES (2, 2, 5, 10);
INSERT INTO task_assignments (task_id, employee_id, hours_worked, completion_percentage) VALUES (3, 3, 10, 50);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Wilson', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Frank', 'Miller', 'frank@company.com', 1);
INSERT INTO projects (title, description, priority, status, client_name) VALUES ('Cloud Deployment', 'Moving servers to AWS', 4, 'active', 'Global Corp');
INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (3, 'Setup VPC', 30, 7);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (3, 'Configure IAM', 20, 6);
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Manager');
INSERT INTO task_assignments (task_id, employee_id, hours_worked, completion_percentage) VALUES (4, 1, 30, 100);
INSERT INTO task_assignments (task_id, employee_id, hours_worked, completion_percentage) VALUES (5, 3, 15, 75);

ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER REFERENCES employees(employee_id);

UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 3 WHERE project_id = 2;
UPDATE projects SET owner_id = 1 WHERE project_id = 3;

UPDATE departments SET manager_employee_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_employee_id = 3 WHERE department_id = 2;
UPDATE departments SET manager_employee_id = 4 WHERE department_id = 3;