DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 350000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('John', 'Doe', 'john@company.com', 1, '2022-01-10');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jane@company.com', 1, '2022-02-15');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Bob', 'Brown', 'bob@company.com', 2, '2023-05-20');

INSERT INTO projects (title, start_date, status, priority) VALUES ('Cloud Migration', '2024-01-01', 'Active', 1);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Brand Refresh', '2024-03-01', 'Planning', 2);

INSERT INTO tasks (project_id, assigned_to, description, due_date) VALUES (1, 1, 'Setup production clusters', '2024-06-01');
INSERT INTO tasks (project_id, assigned_to, description, due_date) VALUES (1, 2, 'Migrate databases', '2024-06-15');

INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Started working on infrastructure');
INSERT INTO task_comments (task_id, author_id, body) VALUES (2, 2, 'Waiting for production access');

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Database Administrator');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DPT-000';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN manager_id INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 3;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 40;
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Headquarters';
ALTER TABLE employees ADD COLUMN termination_date DATE DEFAULT NULL;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN office_number INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100) DEFAULT 'None';
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50) DEFAULT 'General';
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50) DEFAULT 'Initial';
ALTER TABLE departments ADD COLUMN manager_id INTEGER DEFAULT NULL;
ALTER TABLE employees ADD COLUMN profile_summary TEXT DEFAULT 'No summary provided';