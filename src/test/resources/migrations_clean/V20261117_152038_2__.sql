DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000);

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Bob', 'Johnson', 'bob.j@corp.com', 75000, 'active');

INSERT INTO projects (name, description, start_date, budget, priority) VALUES ('Alpha', 'Core infrastructure migration', '2023-01-01', 100000, 3);
INSERT INTO projects (name, description, start_date, budget, priority) VALUES ('Beta', 'Customer portal revamp', '2023-06-01', 50000, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Campaign Manager');

INSERT INTO project_tasks (project_id, title, details, due_date, assigned_to) VALUES (1, 'Setup DB', 'Initialize PostgreSQL 16 cluster', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, title, details, due_date, assigned_to) VALUES (1, 'Auth Module', 'Implement OAuth2 flow', '2023-03-01', 2);
INSERT INTO project_tasks (project_id, title, details, due_date, assigned_to) VALUES (2, 'Social Ads', 'Setup Facebook campaigns', '2023-07-01', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Brown', 'alice.b@corp.com', 95000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Davis', 'charlie.d@corp.com', 60000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Eve', 'White', 'eve.w@corp.com', 88000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Frank', 'Miller', 'frank.m@corp.com', 72000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Grace', 'Wilson', 'grace.w@corp.com', 91000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Henry', 'Moore', 'henry.m@corp.com', 65000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Ivy', 'Taylor', 'ivy.t@corp.com', 89000, 'active');

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

UPDATE projects SET status = 'in-progress' WHERE id = 1;

INSERT INTO project_tasks (project_id, title, details, due_date, assigned_to) VALUES (1, 'Refactor code', 'Clean up legacy codebase', '2023-04-01', 2);
INSERT INTO project_tasks (project_id, title, details, due_date, assigned_to) VALUES (2, 'Email blast', 'Send out promo emails', '2023-08-01', 3);
INSERT INTO project_tasks (project_id, title, details, due_date, assigned_to) VALUES (1, 'API Docs', 'Document Swagger endpoints', '2023-05-01', 1);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
REVOKE ALL ON employees FROM developer_user;
REVOKE ALL ON departments FROM developer_user;

SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(salary) FROM employees;
SELECT name, budget FROM projects WHERE budget > 75000;
SELECT e.first_name, e.last_name, t.title FROM employees e JOIN project_tasks t ON e.id = t.assigned_to;
SELECT d.name as dept_name, count(e.id) as employee_count FROM departments d LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name;