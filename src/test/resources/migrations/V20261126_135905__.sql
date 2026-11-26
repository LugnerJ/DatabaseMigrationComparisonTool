DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 105000, 'Lead Dev');
INSERT INTO projects (title, description, manager_id) VALUES ('Migration Alpha', 'Database upgrade project', 2);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Design Schema', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Write Queries', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Test Migration', 3, 'Pending');
INSERT INTO audit_logs (table_name, operation, user_name) VALUES ('projects', 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 85000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('David', 'Wilson', 'david@company.com', 3, 75000, 'Recruiter');
INSERT INTO projects (title, description, manager_id, budget_estimate) VALUES ('Beta Launch', 'Global rollout', 1, 500000);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Setup Server', 1, 'Done', 10);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Deploy Code', 2, 'In Progress', 20);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Monitor Logs', 3, 'Pending', 5);
INSERT INTO audit_logs (table_name, operation, user_name) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, user_name) VALUES ('departments', 'INSERT', 'admin');
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Developer';
UPDATE projects SET is_completed = TRUE WHERE title = 'Migration Alpha';
UPDATE project_tasks SET status = 'Done' WHERE title = 'Design Schema';
UPDATE project_tasks SET status = 'Done' WHERE title = 'Write Queries';
UPDATE project_tasks SET status = 'Done' WHERE title = 'Test Migration';
INSERT INTO audit_logs (table_name, operation, user_name) VALUES ('project_tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, operation, user_name) VALUES ('projects', 'UPDATE', 'admin');