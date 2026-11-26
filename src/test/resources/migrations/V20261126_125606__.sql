DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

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
    salary INTEGER,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    change_type VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_history TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_history TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 85000, 'Software Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@example.com', 65000, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@example.com', 90000, 'Financial Analyst');

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Alpha', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Beta', '2023-06-01', '2024-06-01', 2, 'Pending');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Gamma', '2023-03-15', '2023-09-15', 3, 'Completed');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Delta', '2023-08-01', '2024-02-01', 4, 'Active');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Epsilon', '2023-10-01', '2024-10-01', 5, 'Active');

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize primary databases', 1, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Design UI', 'Create initial wireframes', 2, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Market Research', 'Gather user feedback', 3, 3);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (4, 'Financial Audit', 'Check Q3 expenses', 1, 5);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (5, 'Research Tech', 'Compare frameworks', 2, 1);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Looks good');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still pending assets');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Survey results in');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Ready for review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Waiting for signoff');

INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (2, 3, 'Marketing');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (3, 4, 'HR Advisor');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (4, 5, 'Lead Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN performed_by_id INTEGER REFERENCES employees(id)