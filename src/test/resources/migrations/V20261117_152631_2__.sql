DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 100000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-20', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-02-01', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2020-11-12', 90000);

INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Marketing Overhaul', '2023-06-01', '2023-11-30', 3, 'Planned');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('HR Portal', '2023-04-01', '2023-09-01', 4, 'Active');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Specialist');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Coordinator');

INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Define Architecture', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Provision Servers', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (2, 'Brand Audit', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (3, 'Employee Database Integration', 1, '2023-05-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_room = '103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_room = '104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_room = '105' WHERE id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 15000.00 WHERE id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 60 WHERE id = 4;

UPDATE departments SET contact_email = 'eng@company.com', head_count = 2 WHERE id = 1;
UPDATE departments SET contact_email = 'mkt@company.com', head_count = 1 WHERE id = 2;
UPDATE departments SET contact_email = 'hr@company.com', head_count = 1 WHERE id = 3;
UPDATE departments SET contact_email = 'fin@company.com', head_count = 1 WHERE id = 4;
UPDATE departments SET contact_email = 'legal@company.com', head_count = 0 WHERE id = 5;

UPDATE employees SET performance_rating = 5 WHERE id = 1;
UPDATE employees SET performance_rating = 4 WHERE id = 2;
UPDATE employees SET performance_rating = 3 WHERE id = 3;
UPDATE employees SET performance_rating = 5 WHERE id = 4;
UPDATE employees SET performance_rating = 4 WHERE id = 5;

UPDATE projects SET security_level = 1 WHERE id = 1;
UPDATE projects SET security_level = 2 WHERE id = 2;
UPDATE projects SET security_level = 3 WHERE id = 3;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN region_code CHAR(3);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE projects ADD COLUMN description_text TEXT;