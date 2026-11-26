DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;
DROP ROLE IF EXISTS user_bob;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HRD', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane@company.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'alice@company.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'White', 'bob@company.com', 68000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Green', 'charlie@company.com', 95000, 4);

INSERT INTO projects (title, description, start_date, lead_employee_id) VALUES ('Database Migration', 'Migrate DB to Postgres 16', '2023-10-01', 1);
INSERT INTO projects (title, description, start_date, lead_employee_id) VALUES ('Cloud Infrastructure', 'Deploying cluster nodes', '2023-11-15', 2);
INSERT INTO projects (title, description, start_date, lead_employee_id) VALUES ('Q4 Marketing', 'Year end campaign', '2023-12-01', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Manager');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Data Import', 2, 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (2, 'Node Setup', 1, 2, 80);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (3, 'Ad Spend Analysis', 1, 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (3, 'Social Media Post', 2, 3, 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
UPDATE projects SET priority_level = 3 WHERE id = 3;

UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Building B' WHERE id = 2;
UPDATE departments SET office_location = 'Building C' WHERE id = 3;
UPDATE departments SET office_location = 'Building D' WHERE id = 4;
UPDATE departments SET office_location = 'Building E' WHERE id = 5;

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Final Review', 3, 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (2, 'Security Audit', 2, 2, 30);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (3, 'Review Copy', 3, 3, 4);

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '14 days' WHERE id = 2;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '21 days' WHERE id = 3;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '28 days' WHERE id = 4;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '35 days' WHERE id = 5;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '42 days' WHERE id = 6;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '49 days' WHERE id = 7;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '56 days' WHERE id = 8;