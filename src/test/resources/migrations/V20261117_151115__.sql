DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-08-10', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'White', 'bob.white@example.com', '2022-03-01', 3);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Database Migration', 'Migrate old data to new schema', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Brand Refresh', 'Update marketing materials', '2023-02-01', '2023-06-01', 2);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Schema Design', 1, 'Completed', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Data Migration Script', 2, 'In Progress', 2);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Logo Design', 1, 'Not Started', 3);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
UPDATE employees SET phone_number = '555-0100' WHERE id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE id = 2;
UPDATE employees SET phone_number = '555-0102' WHERE id = 3;
UPDATE employees SET phone_number = '555-0103' WHERE id = 4;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
DELETE FROM project_tasks WHERE priority > 10;
UPDATE departments SET budget = budget * 1.1 WHERE id = 1;
UPDATE departments SET budget = budget * 1.05 WHERE id = 2;
UPDATE employees SET is_active = FALSE WHERE hire_date < '2020-01-01';
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Green', 'charlie.green@example.com', '2023-01-10', 4);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Cloud Infra', 'Setup AWS env', '2023-04-01', '2023-09-01', 1);
UPDATE project_tasks SET status = 'Completed' WHERE id = 1;
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'VPC Setup', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'IAM Roles', 2, 'Not Started', 1);
UPDATE employees SET email = 'john.d@example.com' WHERE id = 1;
DELETE FROM project_members WHERE project_id = 2;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 3;
UPDATE departments SET internal_code = 'SAL-01' WHERE id = 4;
UPDATE departments SET internal_code = 'OPS-01' WHERE id = 5;
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Blue', 'diana.blue@example.com', '2023-02-01', 5);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (3, 'Backup Policy', 3, 'Not Started', 4);
UPDATE employees SET address = '123 Pine St' WHERE id = 1;
UPDATE employees SET address = '456 Oak Ave' WHERE id = 2;
UPDATE employees SET address = '789 Maple Dr' WHERE id = 3;
UPDATE employees SET address = '321 Birch Rd' WHERE id = 4;
UPDATE employees SET address = '654 Cedar Ln' WHERE id = 5;
UPDATE employees SET address = '987 Elm St' WHERE id = 6;
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 6, 'Admin');
UPDATE projects SET description = 'Complete migration to Postgres' WHERE id = 1;
UPDATE projects SET description = 'Comprehensive brand review' WHERE id = 2;
UPDATE projects SET description = 'Full stack cloud migration' WHERE id = 3;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
UPDATE projects SET progress_pct = 90 WHERE id = 1;
UPDATE projects SET progress_pct = 20 WHERE id = 2;
UPDATE projects SET progress_pct = 10 WHERE id = 3;
UPDATE employees SET phone_number = '555-9999' WHERE email = 'diana.blue@example.com';
DELETE FROM project_tasks WHERE status = 'Cancelled';
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (2, 'Social Media Campaign', 5, 'Not Started', 3);
UPDATE project_tasks SET priority = 1 WHERE id = 3;
UPDATE project_tasks SET priority = 2 WHERE id = 4;
UPDATE project_tasks SET priority = 3 WHERE id = 5;
UPDATE project_tasks SET priority = 4 WHERE id = 6;
UPDATE project_tasks SET priority = 5 WHERE id = 7;
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Eve', 'Yellow', 'eve.yellow@example.com', '2023-05-01', 2);
UPDATE employees SET phone_number = '555-8888', address = '111 Ash St' WHERE id = 7;
GRANT SELECT ON project_members TO analyst_user;
REVOKE INSERT ON departments FROM analyst_user;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = 1 WHERE id = 1;
UPDATE projects SET owner_id = 3 WHERE id = 2;
UPDATE projects SET owner_id = 1 WHERE id = 3;
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Review', 1, 'Not Started', 1);
UPDATE project_tasks SET status = 'Completed' WHERE id = 2;
UPDATE project_tasks SET status = 'Completed' WHERE id = 3;
UPDATE project_tasks SET status = 'Completed' WHERE id = 4;
UPDATE project_tasks SET status = 'Completed' WHERE id = 5;
UPDATE project_tasks SET status = 'Completed' WHERE id = 6;
UPDATE project_tasks SET status = 'Completed' WHERE id = 7;
UPDATE project_tasks SET status = 'Completed' WHERE id = 8;
UPDATE projects SET progress_pct = 100 WHERE id = 1;
UPDATE projects SET progress_pct = 100 WHERE id = 2;
UPDATE projects SET progress_pct = 100 WHERE id = 3;
COMMIT;