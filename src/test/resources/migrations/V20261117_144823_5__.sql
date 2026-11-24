DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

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
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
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
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 1, 'Active');
INSERT INTO projects (project_name, description, start_date, manager_id) VALUES ('Alpha', 'Core infrastructure migration', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Setup Database', '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Configure Networking', '2023-02-15', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 2000000.00, 'Building C', 'SLS01');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, phone_number) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2021-11-10', 3, 'Active', '555-0101');
INSERT INTO projects (project_name, description, start_date, manager_id, status, budget_estimate) VALUES ('Beta', 'Customer portal', '2023-06-01', 1, 'active', 50000.00);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, priority_level, estimated_hours) VALUES (2, 'Design Mockups', '2023-07-01', 3, 2, 40);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, priority_level, estimated_hours) VALUES (2, 'API Integration', '2023-08-01', 2, 1, 80);

UPDATE employees SET phone_number = '555-0001' WHERE id = 1;
UPDATE employees SET phone_number = '555-0002' WHERE id = 2;
UPDATE departments SET internal_code = 'ENG01' WHERE id = 1;
UPDATE departments SET internal_code = 'HR01' WHERE id = 2;
UPDATE projects SET status = 'completed' WHERE id = 1;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;

INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (2, 3, 'Designer', 40);

UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE id = 1;

ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE projects RENAME COLUMN project_name TO name;
ALTER TABLE projects RENAME COLUMN description TO details;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Operations', 3000000.00, 'Building D', 'OPS01');
INSERT INTO employees (first_name, last_name, email, joined_date, department_id, status) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-03-12', 4, 'Active');
INSERT INTO projects (name, details, start_date, manager_id, status, budget_estimate) VALUES ('Gamma', 'New ERP system', '2024-01-01', 3, 'planned', 250000.00);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, priority_level, estimated_hours) VALUES (3, 'Planning Phase', '2024-02-01', 4, 1, 160);

ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;

UPDATE projects SET department_id = 1 WHERE id = 1;
UPDATE projects SET department_id = 1 WHERE id = 2;
UPDATE projects SET department_id = 4 WHERE id = 3;

ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;

INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (3, 4, 'Consultant', 200);

UPDATE employees SET access_level = 3 WHERE id = 1;
UPDATE employees SET access_level = 2 WHERE id = 2;

ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN budget_estimate SET DEFAULT 0.00;

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, priority_level, estimated_hours) VALUES (3, 'Requirement Gathering', '2024-03-01', 4, 2, 100);

ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE projects SET review_date = '2024-12-31' WHERE id = 3;
UPDATE employees SET status = 'Active' WHERE status IS NULL;