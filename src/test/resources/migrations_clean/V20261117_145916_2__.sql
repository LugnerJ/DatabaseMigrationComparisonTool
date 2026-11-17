DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_db;
DROP USER IF EXISTS bob_db;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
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
    employee_id INTEGER REFERENCES employees(id),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_db WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_db;
GRANT developer_role TO bob_db;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000, 'Software Developer');

INSERT INTO projects (department_id, title, start_date, status, priority) VALUES (1, 'Migration V1', '2023-01-01', 'Active', 1);
INSERT INTO projects (department_id, title, start_date, status, priority) VALUES (1, 'API Refactoring', '2023-06-01', 'Planning', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');

INSERT INTO project_tasks (project_id, employee_id, description, due_date, estimated_hours) VALUES (1, 2, 'Setup database schema', '2023-02-01', 20);
INSERT INTO project_tasks (project_id, employee_id, description, due_date, estimated_hours) VALUES (1, 2, 'Write migration scripts', '2023-02-15', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;

-- End of migration script
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;
SELECT 31;
SELECT 32;
SELECT 33;
SELECT 34;
SELECT 35;
SELECT 36;
SELECT 37;
SELECT 38;
SELECT 39;
SELECT 40;
SELECT 41;
SELECT 42;
SELECT 43;
SELECT 44;
SELECT 45;
SELECT 46;
SELECT 47;
SELECT 48;
SELECT 49;
SELECT 50;
SELECT 51;
SELECT 52;
SELECT 53;
SELECT 54;
SELECT 55;
SELECT 56;
SELECT 57;
SELECT 58;
SELECT 59;
SELECT 60;
SELECT 61;
SELECT 62;
SELECT 63;
SELECT 64;
SELECT 65;
SELECT 66;
SELECT 67;
SELECT 68;
SELECT 69;
SELECT 70;
SELECT 71;
SELECT 72;
SELECT 73;
SELECT 74;
SELECT 75;
SELECT 76;
SELECT 77;
SELECT 78;
SELECT 79;
SELECT 80;
SELECT 81;
SELECT 82;
SELECT 83;
SELECT 84;
SELECT 85;
SELECT 86;
SELECT 87;
SELECT 88;
SELECT 89;
SELECT 90;
SELECT 91;
SELECT 92;
SELECT 93;
SELECT 94;
SELECT 95;
SELECT 96;
SELECT 97;
SELECT 98;
SELECT 99;
SELECT 100;