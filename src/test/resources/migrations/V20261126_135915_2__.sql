DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    joined_date DATE,
    assignment_type VARCHAR(50)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Chicago');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000);

INSERT INTO projects (department_id, title, start_date, end_date, priority, status) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress');
INSERT INTO projects (department_id, title, start_date, end_date, priority, status) VALUES (2, 'Social Media Campaign', '2023-09-01', '2023-12-31', 2, 'Planning');

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure VPC and subnets', 1, '2023-07-01 17:00:00', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Migrate DB', 'Move production data to RDS', 2, '2023-08-15 17:00:00', 120);

INSERT INTO project_assignments (employee_id, project_id, role, joined_date, assignment_type) VALUES (1, 1, 'Lead Architect', '2023-06-01', 'Full-time');
INSERT INTO project_assignments (employee_id, project_id, role, joined_date, assignment_type) VALUES (2, 1, 'Database Engineer', '2023-06-05', 'Part-time');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'bob@company.com';
UPDATE projects SET budget_estimate = 100000 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_estimate = 50000 WHERE title = 'Social Media Campaign';
UPDATE tasks SET complexity_score = 5 WHERE title = 'Setup VPC';
UPDATE tasks SET complexity_score = 8 WHERE title = 'Migrate DB';
UPDATE project_assignments SET is_active = TRUE WHERE role = 'Lead Architect';

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);

UPDATE employees SET office_building = 'Building A';
UPDATE departments SET head_of_department = 'John Doe';
UPDATE projects SET project_lead = 'Jane Smith';
UPDATE tasks SET status = 'Pending';
UPDATE project_assignments SET cost_center = 'CC-100';

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;