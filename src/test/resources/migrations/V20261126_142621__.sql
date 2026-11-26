DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INT REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000.00);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup Schema', 'Define table structures', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Import', 'Import legacy data', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Testing', 'Run unit tests', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'Release to production', 4);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Analyst');
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, 60000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 4, 95000.00);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Market Research', 'Planned', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Define Scope', 'Gather requirements', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Data Collection', 'External API usage', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Analysis', 'Interpret metrics', 3);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 2, 'Project Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE projects SET cost_estimate = 5000.00 WHERE project_id = 1;
UPDATE projects SET cost_estimate = 2000.00 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 5 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 8 WHERE task_id = 5;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 6;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 7;
INSERT INTO departments (dept_name, location, budget) VALUES ('Legal', 'Seattle', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, phone_number) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 5, 110000.00, '555-0105');
INSERT INTO projects (project_name, status, manager_id, cost_estimate) VALUES ('Compliance Review', 'Planning', 3, 10000.00);
INSERT INTO project_tasks (project_id, title, description, estimated_hours, priority) VALUES (3, 'Policy Audit', 'Check existing bylaws', 100, 1);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (3, 3, 'Legal Consultant');
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Miami', 400000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, phone_number) VALUES ('Diana', 'Blue', 'diana.blue@corp.com', 6, 80000.00, '555-0106');
INSERT INTO project_tasks (project_id, title, description, estimated_hours, priority) VALUES (1, 'Maintenance', 'System cleanup', 5, 5);
INSERT INTO project_tasks (project_id, title, description, estimated_hours, priority) VALUES (2, 'Dashboard', 'Create visualization', 12, 4);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 4, 'Consultant');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 4, 'Support');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (3, 4, 'Audit Assistant');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'DEPT01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DEPT02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'DEPT03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'DEPT04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'DEPT05' WHERE dept_id = 5;
UPDATE departments SET internal_code = 'DEPT06' WHERE dept_id = 6;
INSERT INTO projects (project_name, status, manager_id, cost_estimate) VALUES ('Global Expansion', 'Stalled', 4, 50000.00);
INSERT INTO project_tasks (project_id, title, description, estimated_hours, priority) VALUES (4, 'Market Analysis', 'Survey local markets', 200, 1);
INSERT INTO project_tasks (project_id, title, description, estimated_hours, priority) VALUES (4, 'Legal Registration', 'Register entities', 150, 2);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (4, 4, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (4, 1, 'Technical Advisor');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (4, 2, 'Strategy Analyst');
ALTER TABLE employees ADD COLUMN hire_notes TEXT;
UPDATE employees SET hire_notes = 'High performance candidate' WHERE emp_id = 1;
UPDATE employees SET hire_notes = 'Expert in marketing analytics' WHERE emp_id = 2;
UPDATE employees SET hire_notes = 'Internal transfer' WHERE emp_id = 3;
UPDATE employees SET hire_notes = 'Finance specialist' WHERE emp_id = 4;
UPDATE employees SET hire_notes = 'Top legal expert' WHERE emp_id = 5;
UPDATE employees SET hire_notes = 'Senior sales lead' WHERE emp_id = 6;
INSERT INTO project_tasks (project_id, title, description, estimated_hours, priority) VALUES (4, 'Documentation', 'Standard operating procedures', 50, 3);
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role