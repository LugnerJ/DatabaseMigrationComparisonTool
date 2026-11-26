DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE intern_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO intern_role;
GRANT SELECT ON projects TO intern_role;
GRANT SELECT ON tasks TO intern_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, '2022-06-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Miller', 'edward@company.com', 3, '2023-01-20', 75000);

INSERT INTO projects (title, start_date, end_date, status, manager_id) VALUES ('Alpha', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO projects (title, start_date, end_date, status, manager_id) VALUES ('Beta', '2024-02-01', '2024-11-30', 'Planning', 2);
INSERT INTO projects (title, start_date, end_date, status, manager_id) VALUES ('Gamma', '2024-03-01', '2024-10-15', 'Completed', 4);

INSERT INTO tasks (project_id, description, priority, assigned_to) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO tasks (project_id, description, priority, assigned_to) VALUES (1, 'Design UI', 2, 2);
INSERT INTO tasks (project_id, description, priority, assigned_to) VALUES (2, 'Draft Requirements', 1, 2);
INSERT INTO tasks (project_id, description, priority, assigned_to) VALUES (3, 'Review Docs', 3, 4);
INSERT INTO tasks (project_id, description, priority, assigned_to) VALUES (3, 'Testing', 1, 5);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'UI Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Business Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'QA');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE;

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE projects SET status = 'Archived' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET priority = 1 WHERE actual_hours > 40;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_emp_name ON employees(last_name, first_name);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_proj ON project_assignments(project_id);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;