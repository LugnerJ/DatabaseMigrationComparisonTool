DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT, INSERT ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON projects TO staff_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Product', 400000.00, 'Building A');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 98000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'abrown@corp.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'White', 'bwhite@corp.com', 82000);

INSERT INTO projects (name, status, manager_id) VALUES ('Alpha Phase', 'In Progress', 1);
INSERT INTO projects (name, status, manager_id) VALUES ('Beta Launch', 'Planning', 2);
INSERT INTO projects (name, status, manager_id) VALUES ('Q4 Refresh', 'On Hold', 1);

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Database Schema', 1, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'API Design', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Marketing Campaign', 1, 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration created.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Reviewed the schema.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Starting the API endpoints.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN weekly_meeting_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN target_growth_rate NUMERIC(5, 2);

-- Final internal consistency check placeholder
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;