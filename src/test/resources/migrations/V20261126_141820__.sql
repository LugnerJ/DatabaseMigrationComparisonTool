DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON project_tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000.00);
INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id) VALUES (1, 'Database Schema Design', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id) VALUES (1, 'API Integration', 2);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Engineer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@corp.com';
UPDATE projects SET estimated_hours = 120 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET priority_level = 1 WHERE task_description = 'Database Schema Design';
UPDATE project_tasks SET priority_level = 2 WHERE task_description = 'API Integration';
UPDATE project_assignments SET is_primary = TRUE WHERE role_name = 'Lead Developer';

INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, priority_level) VALUES (1, 'Documentation', 1, 3);
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, priority_level) VALUES (1, 'Security Audit', 2, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, priority_level) VALUES (1, 'Performance Tuning', 1, 2);
INSERT INTO project_tasks (project_id, task_description, assigned_employee_id, priority_level) VALUES (1, 'Load Testing', 2, 2);

UPDATE projects SET status = 'Active' WHERE project_name = 'Cloud Migration';
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget + 50000.00 WHERE name = 'Engineering';

ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;

UPDATE projects SET manager_id = 1 WHERE project_name = 'Cloud Migration';
UPDATE departments SET head_of_department_id = 2 WHERE name = 'Engineering';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type) VALUES ('departments', 'UPDATE');
INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'UPDATE');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'INSERT');

GRANT SELECT ON audit_log TO manager_user;

UPDATE project_assignments SET hours_allocated = 40 WHERE role_name = 'Lead Developer';
UPDATE project_assignments SET hours_allocated = 30 WHERE role_name = 'Backend Engineer';

ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Post-deployment Review', 3);
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Final Signoff', 1);

UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Database Schema Design';
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'API Integration';

DELETE FROM project_tasks WHERE task_description = 'Final Signoff';
DELETE FROM project_tasks WHERE task_description = 'Post-deployment Review';

COMMIT;