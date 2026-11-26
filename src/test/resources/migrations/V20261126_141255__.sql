DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_contractor BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 5000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 2000000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO projects (title, description, start_date, lead_id, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-10-01', 1, 1);
INSERT INTO projects (title, description, start_date, lead_id, priority) VALUES ('Q4 Sales Drive', 'Boost revenue in target regions', '2023-11-01', 2, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Design architecture', 1, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data sync', 2, 80);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(500);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 1500000.00);
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HRM', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 1200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Legal', 'LEG', 800000.00);
INSERT INTO departments (name, code, budget) VALUES ('Support', 'SUP', 1000000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice@corp.com', 2, '2022-05-10', 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'bob@corp.com', 3, '2022-06-15', 78000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Green', 'charlie@corp.com', 4, '2022-07-20', 82000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('David', 'Black', 'david@corp.com', 5, '2022-08-25', 68000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Yellow', 'eve@corp.com', 6, '2022-09-30', 95000.00);
INSERT INTO projects (title, description, start_date, lead_id, priority) VALUES ('Brand Awareness', 'Social media campaign', '2024-01-01', 3, 3);
INSERT INTO projects (title, description, start_date, lead_id, priority) VALUES ('Policy Rewrite', 'Update internal docs', '2024-02-01', 5, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Ad creation', 3, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Review bylaws', 5, 50);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Legal Lead');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'active' WHERE status = 'planned';
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE id < 3;
UPDATE project_assignments SET allocation_percentage = 100 WHERE employee_id < 5;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE projects SET budget_estimate = 50000 WHERE id = 1;
UPDATE projects SET budget_estimate = 20000 WHERE id = 2;
UPDATE project_tasks SET priority_level = 'high' WHERE id = 1;
UPDATE project_tasks SET priority_level = 'medium' WHERE id = 2;
UPDATE departments SET internal_code_name = 'ENG_DEPT' WHERE id = 1;
UPDATE departments SET internal_code_name = 'SALES_DEPT' WHERE id = 2;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO dept_label;
ALTER TABLE project_tasks RENAME COLUMN title TO task_description;