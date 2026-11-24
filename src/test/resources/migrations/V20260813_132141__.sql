DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000, '2019-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Bob', 'Brown', 'bob.brown@corp.com', 75000, '2021-06-10');

INSERT INTO projects (title, start_date, end_date, manager_id, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, start_date, end_date, manager_id, priority) VALUES ('Brand Refresh', '2023-05-01', '2023-09-01', 3, 2);

INSERT INTO project_tasks (project_id, title, description, status, estimated_hours) VALUES (1, 'Setup Infrastructure', 'Provision servers', 'Completed', 40);
INSERT INTO project_tasks (project_id, title, description, status, estimated_hours) VALUES (1, 'Database Migration', 'Move data to Postgres', 'In Progress', 120);
INSERT INTO project_tasks (project_id, title, description, status, estimated_hours) VALUES (2, 'Design Logos', 'Create new vector assets', 'Pending', 80);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);

UPDATE projects SET progress_percentage = 50 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Initialized project');
INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Migrated schema');
INSERT INTO project_logs (project_id, log_entry) VALUES (2, 'Drafting designs');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE projects SET category = 'Marketing' WHERE id = 2;

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    action_name VARCHAR(100),
    user_performed VARCHAR(100),
    timestamp_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (action_name, user_performed) VALUES ('Table Creation', 'Admin');
INSERT INTO audit_trail (action_name, user_performed) VALUES ('User Creation', 'Admin');
INSERT INTO audit_trail (action_name, user_performed) VALUES ('Data Import', 'Admin');
INSERT INTO audit_trail (action_name, user_performed) VALUES ('Permission Update', 'Admin');