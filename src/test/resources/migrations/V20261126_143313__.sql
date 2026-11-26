DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100) DEFAULT 'USA',
    capacity INTEGER
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT manager_role TO db_admin_user;

INSERT INTO office_locations (name, city, country, capacity) VALUES ('HQ', 'New York', 'USA', 500);
INSERT INTO office_locations (name, city, country, capacity) VALUES ('Branch1', 'London', 'UK', 200);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 1000000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Analytics', 1, 500000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john@example.com', 1, '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 2, '2021-05-15', 75000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Migration Alpha', 'Database update project', '2023-10-01', 'Active');
INSERT INTO tasks (project_id, title, priority, assigned_to, due_date) VALUES (1, 'Refactor DB', 1, 1, '2023-12-31');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Initial phase completed');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);

INSERT INTO audit_logs (table_name, operation, user_identity) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, user_identity) VALUES ('projects', 'INSERT', 'admin');

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_dept_name ON departments(dept_name);

INSERT INTO audit_logs (table_name, operation, user_identity) VALUES ('indexes', 'CREATE', 'admin');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin_user;