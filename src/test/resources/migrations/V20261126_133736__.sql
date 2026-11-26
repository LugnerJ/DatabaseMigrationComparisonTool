DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON project_members TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Davis', 'david@company.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Evans', 'eve@company.com', 4, 90000);

INSERT INTO projects (project_name, status, manager_id) VALUES ('Apollo', 'In Progress', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Zeus', 'Planning', 2);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Hermes', 'Completed', 5);

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize database schema', 1, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Design API', 'Create REST endpoints', 2, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Market Research', 'Analyze competitor trends', 1, 3);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (3, 'Review Contracts', 'Legal review of sales docs', 3, 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET priority_level = 5 WHERE project_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 4;

UPDATE departments SET department_code = 'ENG' WHERE department_id = 1;
UPDATE departments SET department_code = 'MKT' WHERE department_id = 2;
UPDATE departments SET department_code = 'HR' WHERE department_id = 3;
UPDATE departments SET department_code = 'SAL' WHERE department_id = 4;
UPDATE departments SET department_code = 'FIN' WHERE department_id = 5;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Sales Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'HR Support');

UPDATE projects SET cost_code = 'CC-001' WHERE project_id = 1;
UPDATE projects SET cost_code = 'CC-002' WHERE project_id = 2;
UPDATE projects SET cost_code = 'CC-003' WHERE project_id = 3;

UPDATE employees SET office_room = 'A101' WHERE employee_id = 1;
UPDATE employees SET office_room = 'A102' WHERE employee_id = 2;
UPDATE employees SET office_room = 'B201' WHERE employee_id = 3;
UPDATE employees SET office_room = 'C301' WHERE employee_id = 4;
UPDATE employees SET office_room = 'A202' WHERE employee_id = 5;

UPDATE project_tasks SET labels = 'Urgent' WHERE task_id = 1;
UPDATE project_tasks SET labels = 'Backlog' WHERE task_id = 2;
UPDATE project_tasks SET labels = 'Low' WHERE task_id = 3;
UPDATE project_tasks SET labels = 'High' WHERE task_id = 4;

UPDATE projects SET client_name = 'TechCorp' WHERE project_id = 1;
UPDATE projects SET client_name = 'MarketInc' WHERE project_id = 2;
UPDATE projects SET client_name = 'GlobalBiz' WHERE project_id = 3;

UPDATE departments SET contact_person = 'Alice Smith' WHERE department_id = 1;
UPDATE departments SET contact_person = 'Charlie Brown' WHERE department_id = 2;
UPDATE departments SET contact_person = 'David Davis' WHERE department_id = 3;
UPDATE departments SET contact_person = 'Eve Evans' WHERE department_id = 4;
UPDATE departments SET contact_person = 'Finance Lead' WHERE department_id = 5;