DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT SELECT ON tasks TO developer_role;
GRANT INSERT ON task_comments TO developer_role;
GRANT junior_dev_user TO developer_role;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Berlin', 200000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Research', 'Tokyo', 350000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Support', 'Paris', 100000);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@corp.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@corp.com', '2021-03-22', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@corp.com', '2022-07-01', 2, 60000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('David', 'Davis', 'david@corp.com', '2019-11-12', 3, 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Eve', 'Evans', 'eve@corp.com', '2023-02-10', 4, 90000);

INSERT INTO projects (proj_name, start_date, status, lead_id) VALUES ('Alpha', '2024-01-01', 'ACTIVE', 1);
INSERT INTO projects (proj_name, start_date, status, lead_id) VALUES ('Beta', '2024-02-01', 'PLANNED', 2);
INSERT INTO projects (proj_name, start_date, status, lead_id) VALUES ('Gamma', '2024-03-01', 'COMPLETED', 5);

INSERT INTO tasks (proj_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize Postgres', 1, 1);
INSERT INTO tasks (proj_id, title, description, priority, assigned_to) VALUES (1, 'API Design', 'Design endpoints', 2, 2);
INSERT INTO tasks (proj_id, title, description, priority, assigned_to) VALUES (2, 'UI Mockups', 'Create wireframes', 3, 3);
INSERT INTO tasks (proj_id, title, description, priority, assigned_to) VALUES (3, 'Research Paper', 'Document findings', 1, 5);
INSERT INTO tasks (proj_id, title, description, priority, assigned_to) VALUES (2, 'Backend Auth', 'Implement JWT', 2, 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting now.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Let me know if you need help.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'API design is finalized.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Drafts submitted.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 2, 'Work in progress.');

INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (2, 3, 'UX Designer');
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (3, 5, 'Research Scientist');
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (2, 2, 'DevOps');

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'IN_PROGRESS' WHERE status = 'PLANNED' AND proj_name LIKE 'B%';
UPDATE tasks SET priority = 5 WHERE title ILIKE '%Auth%';
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Research';
UPDATE task_comments SET content = 'Archived' WHERE created_at < '2023-01-01';

-- Extended maintenance/cleanup simulation for length
INSERT INTO task_attachments (task_id, file_path) VALUES (1, '/docs/schema.sql');
INSERT INTO task_attachments (task_id, file_path) VALUES (2, '/docs/api_spec.pdf');
INSERT INTO task_attachments (task_id, file_path) VALUES (3, '/docs/mockup.png');
INSERT INTO task_attachments (task_id, file_path) VALUES (4, '/docs/findings.docx');
INSERT INTO task_attachments (task_id, file_path) VALUES (5, '/docs/auth.md');