DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user_01;
DROP ROLE IF EXISTS app_user_02;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INT DEFAULT 100
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER app_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_01;
GRANT employee_role TO app_user_02;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO departments (name, location, budget, status) VALUES ('IT', 'Building A', 500000.00, 'active');
INSERT INTO departments (name, location, budget, status) VALUES ('HR', 'Building B', 150000.00, 'active');
INSERT INTO departments (name, location, budget, status) VALUES ('Sales', 'Building C', 300000.00, 'active');

INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, '555-0102');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, '555-0103');

INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 5, 'Moving all data to PostgreSQL');
INSERT INTO projects (title, start_date, end_date, priority, description) VALUES ('Website Redesign', '2023-06-01', '2024-06-01', 3, 'Improving frontend experience');

INSERT INTO tasks (project_id, title, status, assigned_to, due_date, category) VALUES (1, 'Backup old DB', 'done', 1, '2023-02-01', 'Infrastructure');
INSERT INTO tasks (project_id, title, status, assigned_to, due_date, category) VALUES (1, 'Setup Schema', 'in-progress', 2, '2023-03-01', 'Development');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Developer', 80);

INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Backup completed successfully.', 1);
INSERT INTO task_comments (task_id, content, author_id) VALUES (2, 'Started schema creation.', 2);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'open';

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_proj_title ON projects(title);

COMMIT;