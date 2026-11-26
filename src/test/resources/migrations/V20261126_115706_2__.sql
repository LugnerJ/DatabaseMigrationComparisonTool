DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev_role;
DROP ROLE IF EXISTS migration_user_01;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev_role;
CREATE USER migration_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_by VARCHAR(100),
    log_data TEXT,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT, INSERT ON projects TO junior_dev_role;
GRANT SELECT, INSERT ON project_assignments TO junior_dev_role;
GRANT ALL PRIVILEGES ON TABLE departments TO migration_user_01;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_user_01;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_user_01;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO migration_user_01;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_user_01;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN min_salary INTEGER;
ALTER TABLE departments ADD COLUMN max_salary INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR-001');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bob.brown@corp.com', 65000);
INSERT INTO projects (name, description, priority) VALUES ('Cloud Migration', 'Migrate legacy app to AWS', 1);
INSERT INTO projects (name, description, priority) VALUES ('New Website', 'Redesign customer portal', 2);
INSERT INTO project_assignments (employee_id, project_id, role_assigned, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (employee_id, project_id, role_assigned, hours_allocated) VALUES (2, 1, 'Dev', 120);
INSERT INTO project_assignments (employee_id, project_id, role_assigned, hours_allocated) VALUES (3, 2, 'Design', 80);
INSERT INTO audit_logs (table_name, operation, performed_by, log_data) VALUES ('employees', 'INSERT', 'admin', 'Added new employee John Doe');
INSERT INTO audit_logs (table_name, operation, performed_by, log_data) VALUES ('projects', 'INSERT', 'admin', 'Created project Cloud Migration');
UPDATE employees SET salary = 90000 WHERE id = 1;
UPDATE projects SET is_completed = TRUE WHERE id = 1;
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE projects SET progress_percentage = 50 WHERE id = 2;
INSERT INTO audit_logs (table_name, operation, performed_by, log_data) VALUES ('employees', 'UPDATE', 'admin', 'Updated John Doe salary');
INSERT INTO audit_logs (table_name, operation, performed_by, log_data) VALUES ('projects', 'UPDATE', 'admin', 'Updated project progress');
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM audit_logs;
SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE priority < 3;
SELECT name, location FROM departments WHERE budget > 200000;
SELECT * FROM employees JOIN departments ON employees.department_id = departments.id;
SELECT * FROM project_assignments JOIN employees ON project_assignments.employee_id = employees.id;
SELECT * FROM projects JOIN project_assignments ON projects.id = project_assignments.project_id;
SELECT e.first_name, e.last_name, d.name AS dept_name FROM employees e LEFT JOIN departments d ON e.department_id = d.id;
SELECT p.name, e.first_name FROM projects p JOIN project_assignments pa ON p.id = pa.project_id JOIN employees e ON pa.employee_id = e.id;
SELECT department_id, COUNT(*) FROM employees GROUP BY department_id;
SELECT role_assigned, SUM(hours_allocated) FROM project_assignments GROUP BY role_assigned;
SELECT department_id, AVG(salary) FROM employees GROUP BY department_id HAVING AVG(salary) > 70000;
SELECT table_name, COUNT(*) FROM audit_logs GROUP BY table_name;