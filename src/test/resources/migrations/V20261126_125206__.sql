DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    base_salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE junior_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO junior_role;
GRANT SELECT ON employees TO junior_role;
GRANT SELECT ON projects TO junior_role;
GRANT SELECT ON project_tasks TO junior_role;
GRANT SELECT ON project_assignments TO junior_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2021-08-10', 2, 70000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2022-02-14', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, base_salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', '2020-11-30', 4, 75000.00);

INSERT INTO projects (title, description, start_date, department_id) VALUES ('Cloud Migration', 'Migrate on-premise servers to AWS', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('New Website', 'Launch new marketing website', '2023-03-01', 2);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('Recruitment Drive', 'Increase headcount by 20%', '2023-04-01', 3);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('CRM Upgrade', 'Upgrade sales CRM system', '2023-06-01', 4);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('Warehouse Automation', 'Automate warehouse logistics', '2023-07-01', 5);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status) VALUES (1, 'Initial Analysis', 3, 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status) VALUES (1, 'Data Migration', 5, 2, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status) VALUES (2, 'Design Mockups', 4, 3, 'TODO');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status) VALUES (3, 'Job Posting', 2, 4, 'TODO');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status) VALUES (4, 'Vendor Selection', 3, 5, 'IN_PROGRESS');

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (2, 1, 'Cloud Engineer', 120);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (3, 2, 'UI Designer', 80);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (4, 3, 'HR Coordinator', 40);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (5, 4, 'Sales Analyst', 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET status = 'ACTIVE' WHERE id < 3;
UPDATE projects SET status = 'ON_HOLD' WHERE id >= 3;

UPDATE departments SET location = 'Building A' WHERE id = 1;
UPDATE departments SET location = 'Building B' WHERE id = 2;
UPDATE departments SET location = 'Building C' WHERE id = 3;
UPDATE departments SET location = 'Building D' WHERE id = 4;
UPDATE departments SET location = 'Building E' WHERE id = 5;

UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '30 days' WHERE id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '60 days' WHERE id = 2;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '90 days' WHERE id = 3;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '120 days' WHERE id = 4;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '150 days' WHERE id = 5;

UPDATE project_assignments SET is_billable = FALSE WHERE hours_allocated < 50;

ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN created_by_user VARCHAR(50);

UPDATE employees SET internal_rank = 5 WHERE id = 1;
UPDATE employees SET internal_rank = 4 WHERE id = 2;
UPDATE employees SET internal_rank = 3 WHERE id = 3;
UPDATE employees SET internal_rank = 2 WHERE id = 4;
UPDATE employees SET internal_rank = 1 WHERE id = 5;

UPDATE projects SET priority_level = 10 WHERE id = 1;
UPDATE projects SET priority_level = 8 WHERE id = 2;
UPDATE projects SET priority_level = 6 WHERE id = 3;
UPDATE projects SET priority_level = 4 WHERE id = 4;
UPDATE projects SET priority_level = 2 WHERE id = 5;

UPDATE departments SET head_of_department = 1 WHERE id = 1;
UPDATE departments SET head_of_department = 3 WHERE id = 2;
UPDATE departments SET head_of_department = 4 WHERE id = 3;
UPDATE departments SET head_of_department = 5 WHERE id = 4;
UPDATE departments SET head_of_department = 2 WHERE id = 5;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 120 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 160 WHERE id = 4;
UPDATE project_tasks SET estimated_hours = 200 WHERE id = 5;

UPDATE project_assignments SET created_by_user = 'admin_system' WHERE id > 0;