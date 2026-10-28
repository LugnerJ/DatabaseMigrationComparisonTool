DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_user_1;
DROP USER IF EXISTS application_user_2;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    last_login TIMESTAMP
);

CREATE USER application_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_1;

GRANT SELECT ON departments TO application_user_2;
GRANT SELECT ON employees TO application_user_2;
GRANT SELECT ON projects TO application_user_2;
GRANT SELECT ON project_members TO application_user_2;
GRANT SELECT ON project_tasks TO application_user_2;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 92000, '2019-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', 70000, '2021-06-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Alice', 'White', 'awhite@corp.com', 65000, '2022-09-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Charlie', 'Black', 'cblack@corp.com', 75000, '2023-01-05');

INSERT INTO projects (title, start_date, end_date, status, priority, description) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1, 'Move infrastructure to cloud');
INSERT INTO projects (title, start_date, end_date, status, priority, description) VALUES ('Marketing Refresh', '2024-02-01', '2024-06-01', 'Planning', 2, 'Update website assets');
INSERT INTO projects (title, start_date, end_date, status, priority, description) VALUES ('Internal Portal', '2024-03-01', '2024-09-30', 'Not Started', 3, 'Build HR employee portal');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Lead Designer');

INSERT INTO project_tasks (project_id, assignee_id, title, deadline, estimated_hours) VALUES (1, 1, 'Review Architecture', '2024-02-01', 40);
INSERT INTO project_tasks (project_id, assignee_id, title, deadline, estimated_hours) VALUES (1, 2, 'Deploy Staging', '2024-03-01', 80);
INSERT INTO project_tasks (project_id, assignee_id, title, deadline, estimated_hours) VALUES (2, 3, 'Design UI Mockups', '2024-03-15', 120);

ALTER TABLE users_auth ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE id = 2;
UPDATE projects SET internal_code = 'PROJ-003' WHERE id = 3;

UPDATE project_tasks SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE project_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE project_id = 3;

UPDATE departments SET region_code = 'NA-01' WHERE id = 1;
UPDATE departments SET region_code = 'NA-02' WHERE id = 2;
UPDATE departments SET region_code = 'EU-01' WHERE id = 3;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE department_id = 2;
UPDATE employees SET office_building = 'Building C' WHERE department_id = 3;
UPDATE employees SET office_building = 'Building D' WHERE department_id = 4;
UPDATE employees SET office_building = 'Building E' WHERE department_id = 5;

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE projects SET manager_id = 4 WHERE id = 3;

UPDATE departments SET manager_id = 1 WHERE id = 1;
UPDATE departments SET manager_id = 3 WHERE id = 2;
UPDATE departments SET manager_id = 4 WHERE id = 3;
UPDATE departments SET manager_id = 5 WHERE id = 4;
UPDATE departments SET manager_id = 5 WHERE id = 5;

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN code_prefix VARCHAR(5);

UPDATE employees SET performance_rating = 5 WHERE id = 1;
UPDATE employees SET performance_rating = 4 WHERE id = 2;
UPDATE employees SET performance_rating = 3 WHERE id = 3;
UPDATE employees SET performance_rating = 4 WHERE id = 4;
UPDATE employees SET performance_rating = 5 WHERE id = 5;

UPDATE departments SET code_prefix = 'ENG' WHERE id = 1;
UPDATE departments SET code_prefix = 'MKT' WHERE id = 2;
UPDATE departments SET code_prefix = 'HR' WHERE id = 3;
UPDATE departments SET code_prefix = 'SAL' WHERE id = 4;
UPDATE departments SET code_prefix = 'FIN' WHERE id = 5;

UPDATE projects SET owner_id = 1 WHERE id = 1;
UPDATE projects SET owner_id = 3 WHERE id = 2;
UPDATE projects SET owner_id = 4 WHERE id = 3;

ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN note TEXT;
ALTER TABLE users_auth ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET note = 'Primary focus' WHERE id = 1;
UPDATE project_tasks SET note = 'Secondary' WHERE id = 2;
UPDATE project_tasks SET note = 'Initial design phase' WHERE id = 3;

ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;

UPDATE departments SET floor_number = 1 WHERE id = 1;
UPDATE departments SET floor_number = 2 WHERE id = 2;
UPDATE departments SET floor_number = 3 WHERE id = 3;
UPDATE departments SET floor_number = 4 WHERE id = 4;
UPDATE departments SET floor_number = 5 WHERE id = 5;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;

GRANT USAGE ON SCHEMA public TO application_user_1;
GRANT USAGE ON SCHEMA public TO application_user_2;