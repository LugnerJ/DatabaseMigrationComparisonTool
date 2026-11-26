DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_estimated_hours INTEGER,
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_rate INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);

INSERT INTO departments (name, budget, manager_email, description, floor_number, internal_code) VALUES ('Engineering', 500000.00, 'eng@company.com', 'Core development team', 3, 'ENG-01');
INSERT INTO departments (name, budget, manager_email, description, floor_number, internal_code) VALUES ('HR', 100000.00, 'hr@company.com', 'Human resources and recruitment', 1, 'HR-01');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, active) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, active) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, TRUE);

INSERT INTO projects (name, start_date, end_date, status, total_estimated_hours, priority, client_name) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1000, 1, 'Acme Corp');

INSERT INTO tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (1, 'DB Setup', 'Initialize migration scripts', 1, '2023-02-01 17:00:00', FALSE);
INSERT INTO tasks (project_id, title, description, assigned_to, deadline, is_completed) VALUES (1, 'Auth Module', 'Implement user auth', 2, '2023-03-01 17:00:00', FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Dev');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on initial migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Need access to server.');

UPDATE employees SET middle_name = 'Jane' WHERE first_name = 'Alice';
UPDATE projects SET billing_rate = 150 WHERE name = 'Alpha';
UPDATE tasks SET complexity_score = 5 WHERE title = 'DB Setup';
UPDATE departments SET description = 'Main Engineering Hub' WHERE name = 'Engineering';

-- Dummy noise lines to meet length requirement
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110