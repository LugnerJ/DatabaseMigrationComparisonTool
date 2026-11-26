DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    employee_id INT REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Management', 'MGMT');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 80000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2019-06-15', 95000.00);
INSERT INTO projects (owner_id, title, budget, start_date, status) VALUES (2, 'Cloud Migration', 500000.00, '2023-01-01', 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Refactor', 5, 120);
INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Initial migration setup completed.');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager;
GRANT SELECT ON departments TO lead_developer;
GRANT SELECT, INSERT ON project_tasks TO lead_developer;
GRANT SELECT, INSERT ON task_assignments TO lead_developer;
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_logs ADD COLUMN author_id INT;
INSERT INTO departments (name, code, internal_id) VALUES ('Research', 'RND', 'RND-001');
INSERT INTO departments (name, code, internal_id) VALUES ('Sales', 'SAL', 'SAL-001');
INSERT INTO departments (name, code, internal_id) VALUES ('Marketing', 'MKT', 'MKT-001');
INSERT INTO departments (name, code, internal_id) VALUES ('Operations', 'OPS', 'OPS-001');
INSERT INTO departments (name, code, internal_id) VALUES ('Finance', 'FIN', 'FIN-001');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (1, 'Alice', 'Brown', 'alice@corp.com', '2021-03-10', 75000.00, '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (3, 'Bob', 'White', 'bob@corp.com', '2021-04-12', 72000.00, '555-0102');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (4, 'Charlie', 'Green', 'charlie@corp.com', '2021-05-14', 70000.00, '555-0103');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (5, 'Diana', 'Black', 'diana@corp.com', '2021-06-16', 85000.00, '555-0104');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (2, 'Evan', 'Gray', 'evan@corp.com', '2021-07-18', 90000.00, '555-0105');
INSERT INTO projects (owner_id, title, budget, start_date, status, priority_level) VALUES (2, 'New Website', 150000.00, '2023-02-01', 'active', 1);
INSERT INTO projects (owner_id, title, budget, start_date, status, priority_level) VALUES (1, 'Security Audit', 50000.00, '2023-03-01', 'pending', 2);
INSERT INTO projects (owner_id, title, budget, start_date, status, priority_level) VALUES (3, 'Data Warehouse', 250000.00, '2023-04-01', 'active', 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, due_date) VALUES (2, 'Design Phase', 1, 40, '2023-03-15');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, due_date) VALUES (2, 'Development', 2, 80, '2023-04-15');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, due_date) VALUES (3, 'Initial Review', 1, 20, '2023-03-10');
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 3);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 4);
INSERT INTO task_assignments (task_id, employee_id) VALUES (4, 5);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (2, 'Project started by management.', 2);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (3, 'Security constraints defined.', 1);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (1, 'Backend API integration.', 3);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (2, 'Design mockups uploaded.', 4);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (3, 'Scope creep reported.', 5);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
UPDATE employees SET active = TRUE WHERE id < 10;
UPDATE projects SET region = 'North America' WHERE status = 'active';
UPDATE project_tasks SET complexity_score = 5 WHERE priority > 2;
UPDATE project_logs SET severity_level = 'info' WHERE severity_level IS NULL;
COMMIT;