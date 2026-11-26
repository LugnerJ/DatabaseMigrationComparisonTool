DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100)
);
CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    hours_worked NUMERIC(5, 2)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON tasks TO team_lead;
GRANT SELECT, INSERT ON task_comments TO team_lead;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO projects (title, description, department_id) VALUES ('Alpha', 'Core System Upgrade', 1);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Database Schema Design', 'in_progress', 1);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'API Integration', 'todo', 2);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Starting phase 1 of schema design');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Refining index strategy');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO employee_tasks (employee_id, task_id, hours_worked) VALUES (1, 1, 8.5);
INSERT INTO employee_tasks (employee_id, task_id, hours_worked) VALUES (2, 1, 7.0);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 75000.00);
INSERT INTO projects (title, description, department_id) VALUES ('Beta', 'Market Expansion', 3);
INSERT INTO tasks (project_id, title, status, priority) VALUES (2, 'Competitor Analysis', 'todo', 3);
INSERT INTO tasks (project_id, title, status, priority) VALUES (2, 'Draft Campaign', 'todo', 1);
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Initial market research completed');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');
INSERT INTO employee_tasks (employee_id, task_id, hours_worked) VALUES (3, 3, 4.0);
UPDATE departments SET budget = budget * 1.05 WHERE code = 'ENG';
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE tasks SET status = 'completed' WHERE id = 1;
UPDATE tasks SET estimated_hours = 40.0 WHERE id = 1;
UPDATE tasks SET estimated_hours = 20.0 WHERE id = 2;
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND', 450000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 4, 110000.00);
INSERT INTO projects (title, description, department_id) VALUES ('Gamma', 'Quantum Computing', 4);
INSERT INTO tasks (project_id, title, status, priority) VALUES (3, 'Review Hardware Specs', 'todo', 1);
INSERT INTO task_comments (task_id, comment_text) VALUES (4, 'Need to order new sensors');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Research Scientist');
INSERT INTO employee_tasks (employee_id, task_id, hours_worked) VALUES (4, 4, 12.0);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
UPDATE departments SET location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET location = 'Building B' WHERE code = 'HR';
UPDATE departments SET location = 'Building C' WHERE code = 'MKT';
UPDATE departments SET location = 'Building D' WHERE code = 'SLS';
UPDATE departments SET location = 'Building E' WHERE code = 'FIN';
UPDATE departments SET location = 'Building F' WHERE code = 'RND';
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE projects SET manager_id = 4 WHERE id = 3;
UPDATE tasks SET created_by = 1 WHERE id = 1;
UPDATE tasks SET created_by = 1 WHERE id = 2;
UPDATE tasks SET created_by = 3 WHERE id = 3;
UPDATE tasks SET created_by = 3 WHERE id = 4;
UPDATE tasks SET created_by = 4 WHERE id = 5;
INSERT INTO departments (name, code, budget) VALUES ('Legal', 'LEG', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 5, 95000.00);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Legal Compliance Check', 'todo', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 5, 'Legal Counsel');
INSERT INTO employee_tasks (employee_id, task_id, hours_worked) VALUES (5, 6, 2.0);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'normal';
ALTER TABLE tasks ADD COLUMN complexity INTEGER DEFAULT 1;
UPDATE projects SET priority_level = 'high' WHERE id = 1;
UPDATE projects SET priority_level = 'medium' WHERE id = 2;
UPDATE projects SET priority_level = 'high' WHERE id = 3;
UPDATE tasks SET complexity = 5 WHERE id = 1;
UPDATE tasks SET complexity = 3 WHERE id = 2;
UPDATE tasks SET complexity = 2 WHERE id = 3;
UPDATE tasks SET complexity = 4 WHERE id = 4;
UPDATE tasks SET complexity = 3 WHERE id = 5;
UPDATE tasks SET complexity = 1 WHERE id = 6;
INSERT INTO departments (name, code, budget) VALUES ('IT', 'ITP', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 6, 70000.00);
INSERT INTO projects (title, description, department_id) VALUES ('Delta', 'Network Security', 6);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Firewall Setup', 'todo', 1);
INSERT INTO task_comments (task_id, comment_text) VALUES (7, 'Initiating network lockdown');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 6, 'Network Admin');
INSERT INTO employee_tasks (employee_id, task_id, hours_worked) VALUES (6, 7, 5.0)