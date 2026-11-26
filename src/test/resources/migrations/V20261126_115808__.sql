DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_milestones TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 5000000, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 2000000, 'MKT-001');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 'Lead Architect');
INSERT INTO projects (department_id, title, description, start_date, priority, status) VALUES (1, 'Cloud Migration', 'Moving infrastructure to AWS', '2023-10-01', 3, 'in-progress');
INSERT INTO project_milestones (project_id, name, due_date, is_completed) VALUES (1, 'Assessment', '2023-11-01', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Full-stack Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'System Architect');
UPDATE projects SET progress_percentage = 25, complexity_level = 'High' WHERE title = 'Cloud Migration';
UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE email = 'john.doe@corp.com';
UPDATE departments SET last_audit_date = '2024-01-15' WHERE internal_code = 'ENG-001';
UPDATE projects SET budget_allocated = 150000 WHERE title = 'Cloud Migration';
UPDATE employees SET bank_account_number = 'DE123456789' WHERE email = 'jane.smith@corp.com';
UPDATE departments SET operational_hours = '09:00 - 18:00' WHERE name = 'Engineering';
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building C', 3000000, 'SLS-001');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', 75000, 'Sales Manager');
INSERT INTO projects (department_id, title, description, start_date, priority, status) VALUES (3, 'Q4 Expansion', 'Expanding market reach', '2023-12-01', 2, 'planned');
INSERT INTO project_milestones (project_id, name, due_date, is_completed) VALUES (2, 'Strategy Review', '2023-12-15', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Lead Strategist');
UPDATE projects SET progress_percentage = 5, complexity_level = 'Medium' WHERE title = 'Q4 Expansion';
UPDATE employees SET phone_number = '555-0202', address = '456 Oak St' WHERE email = 'alice.brown@corp.com';
UPDATE departments SET last_audit_date = '2024-02-01' WHERE internal_code = 'SLS-001';
UPDATE projects SET budget_allocated = 50000 WHERE title = 'Q4 Expansion';
UPDATE employees SET bank_account_number = 'DE987654321' WHERE email = 'alice.brown@corp.com';
UPDATE departments SET operational_hours = '08:00 - 17:00' WHERE name = 'Sales';