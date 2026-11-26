DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 900000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 3, '2022-06-12');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, '2023-02-20');

INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', 1, 'in-progress');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('Website Redesign', '2024-02-01', 3, 'planned');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('HR Portal', '2024-03-01', 4, 'planned');

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup AWS environment', 'Initial VPC configuration', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Migrate DB', 'Move local data to RDS', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Design wireframes', 'Create UI/UX for new site', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Define requirements', 'Document user stories', 2);

INSERT INTO project_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, employee_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, employee_id) VALUES (3, 3);
INSERT INTO project_assignments (task_id, employee_id) VALUES (4, 4);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'HR Specialist');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET cost_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET cost_estimate = 25000.00 WHERE id = 2;
UPDATE projects SET cost_estimate = 10000.00 WHERE id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 15 WHERE id = 4;

DELETE FROM project_assignments WHERE task_id = 3;
DELETE FROM project_tasks WHERE id = 3;

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Update Logo', 5);
UPDATE projects SET cost_estimate = 27000.00 WHERE id = 2;
UPDATE employees SET email = 'john.d@company.com' WHERE id = 1;
UPDATE employees SET phone_number = '555-9999' WHERE id = 1;
UPDATE departments SET budget = 800000.00 WHERE code = 'FIN';
UPDATE projects SET status = 'active' WHERE id = 2;
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Assistant');
UPDATE employees SET last_name = 'Doe-Smith' WHERE id = 1;
UPDATE project_tasks SET priority = 3 WHERE id = 4;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE task_id = 4;
UPDATE projects SET manager_id = 5 WHERE id = 3;
UPDATE employees SET is_active = TRUE WHERE id = 5;
UPDATE departments SET budget = 260000.00 WHERE code = 'HR';
UPDATE projects SET name = 'New Website' WHERE id = 2;
UPDATE project_tasks SET description = 'Update the company logo' WHERE id = 5;
UPDATE projects SET end_date = '2024-12-31' WHERE id = 2;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Dave', 'Wilson', 'dave.w@company.com', 4, '2024-04-01');
UPDATE projects SET cost_estimate = 12000.00 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 18 WHERE id = 4;
UPDATE departments SET name = 'Engineering Division' WHERE code = 'ENG';
UPDATE project_members SET role = 'Lead Designer' WHERE employee_id = 3 AND project_id = 2;
UPDATE employees SET address = '789 Pine Rd' WHERE id = 3;
UPDATE projects SET status = 'in-progress' WHERE id = 3;
UPDATE projects SET end_date = '2024-06-30' WHERE id = 3;
UPDATE employees SET phone_number = '555-8888' WHERE id = 2;
UPDATE departments SET budget = 1600000.00 WHERE code = 'ENG';
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE project_tasks SET priority = 1 WHERE id = 1;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE id = 1;
UPDATE employees SET emergency_contact = 'Bob Smith' WHERE id = 2;
UPDATE projects SET status = 'on-hold' WHERE id = 3;
UPDATE project_tasks SET description = 'Review ledger records' WHERE id = 4;
UPDATE projects SET name = 'Cloud Migration 2.0' WHERE id = 1;
UPDATE employees SET last_name = 'Doe-Smith-Brown' WHERE id = 1;
UPDATE departments SET code = 'ENG_NEW' WHERE code = 'ENG';
UPDATE projects SET cost_estimate = 55000.00 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 45 WHERE id = 1;
UPDATE employees SET email = 'john.ds@company.com' WHERE id = 1;
UPDATE project_members SET role = 'Project Lead' WHERE employee_id = 1 AND project_id = 1;
UPDATE projects SET end_date = '2024-08-01' WHERE id = 1;
UPDATE departments SET budget = 1650000.00 WHERE code = 'ENG_NEW';
UPDATE projects SET status = 'completed' WHERE id = 2;
UPDATE project_tasks SET priority = 2 WHERE id = 5;
UPDATE employees SET phone_number = '555-7777' WHERE id = 3;
UPDATE projects SET cost_estimate = 28000.00 WHERE id = 2;
UPDATE employees SET address = '101 Maple Ave' WHERE id = 4;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE projects SET name = 'Cloud Migration Final' WHERE id = 1;
UPDATE projects SET status = 'archived' WHERE id = 1;
UPDATE employees SET email = 'jane.s@company.com' WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 4;
UPDATE projects SET cost_estimate = 13000.00 WHERE id = 3;
UPDATE employees SET emergency_contact = 'Alice Doe' WHERE id = 3;
UPDATE departments SET budget = 270000.00 WHERE code = 'HR';
UPDATE projects SET name = 'HR Portal Phase 1' WHERE id = 3;
UPDATE project_tasks SET description = 'Phase 1 development' WHERE id = 4;
UPDATE projects SET end_date = '2024-07-15' WHERE id = 3;
UPDATE employees SET phone_number = '555-6666' WHERE id = 4;
UPDATE projects SET manager_id = 4 WHERE id = 3;
UPDATE project_members SET role = 'Project Coordinator' WHERE employee_id = 4 AND project_id = 3;
UPDATE employees SET last_name = 'Johnson-Davis' WHERE id = 3;
UPDATE projects SET status = 'in-progress' WHERE id = 3;
UPDATE project_tasks SET priority = 1 WHERE id = 4;
UPDATE employees SET emergency_contact = 'Charlie Brown' WHERE id = 4;
UPDATE departments SET budget = 950000.00 WHERE code = 'SAL';
UPDATE projects SET cost_estimate = 15000.00 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 25 WHERE id = 4;
UPDATE projects SET name = 'HR Portal Full' WHERE id = 3;
UPDATE employees SET email = 'alice.jd@company.com' WHERE id = 3;
UPDATE project_members SET role = 'Manager' WHERE employee_id = 4 AND project_id = 3;
UPDATE projects SET end_date = '2024-09-01' WHERE id = 3;
UPDATE employees SET phone_number = '555-5555' WHERE id = 5;
UPDATE projects SET manager_id = 6 WHERE id = 3;
UPDATE projects SET status = 'completed' WHERE id = 3;
UPDATE project_tasks SET description = 'Final phase completion' WHERE id = 4;
UPDATE projects SET cost_estimate = 20000.00 WHERE id = 3;
UPDATE employees SET emergency_contact = 'Dave Wilson' WHERE id = 5;
UPDATE departments SET budget = 1000000.00 WHERE code = 'SAL';
UPDATE employees SET last_name = 'Wilson-Jr' WHERE id = 6;
UPDATE projects SET name = 'HR Portal Closed' WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 30 WHERE id = 4;
UPDATE employees SET email = 'dave.wilson.jr@company.com' WHERE id = 6;
UPDATE projects SET end_date = '2024-10-01' WHERE id = 3;
UPDATE employees SET phone_number = '555-4444' WHERE id = 6;
UPDATE projects SET manager_id = 6 WHERE id = 3;
UPDATE projects SET status = 'archived' WHERE id = 3;
UPDATE project_tasks SET description = 'All tasks closed' WHERE id = 4;
UPDATE projects SET cost_estimate = 25000.00 WHERE id = 3;
UPDATE employees SET emergency_contact = 'None' WHERE id = 6;
UPDATE departments SET budget = 1050000.00 WHERE code = 'SAL'