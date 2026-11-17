DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 150000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 300000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'robert.b@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Emily', 'Davis', 'emily.d@example.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Michael', 'Wilson', 'michael.w@example.com', 4, 75000);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Alpha', 'Initial migration', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Beta', 'UI revamp', '2023-02-01', 2);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Gamma', 'Cloud integration', '2023-03-01', 3);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Delta', 'Security audit', '2023-04-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Epsilon', 'Mobile support', '2023-05-01', 2);

INSERT INTO tasks (project_id, title, due_date, estimated_hours) VALUES (1, 'Schema design', '2023-01-15', 20);
INSERT INTO tasks (project_id, title, due_date, estimated_hours) VALUES (1, 'Data import', '2023-01-20', 10);
INSERT INTO tasks (project_id, title, due_date, estimated_hours) VALUES (2, 'CSS cleanup', '2023-02-15', 15);
INSERT INTO tasks (project_id, title, due_date, estimated_hours) VALUES (3, 'API docs', '2023-03-15', 25);
INSERT INTO tasks (project_id, title, due_date, estimated_hours) VALUES (4, 'Password policy', '2023-04-15', 30);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting design phase.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Looks good.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Ready for import.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Cleaning styles.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 3, 'Updating policy.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 1, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;

UPDATE employees SET phone_number = '555-0100' WHERE id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE id = 2;
UPDATE tasks SET priority_level = 1 WHERE id = 1;
UPDATE tasks SET severity = 'High' WHERE id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE id = 1;
UPDATE projects SET is_confidential = TRUE WHERE id = 4;
UPDATE departments SET division_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET cost_center = 'CC-100' WHERE id = 1;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-0000';
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'Medium';
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';