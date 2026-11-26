DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_departments (
    employee_id INT REFERENCES employees(id),
    department_id INT REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Smith', 'alice@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'Jones', 'bob@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Brown', 'charlie@example.com');

INSERT INTO projects (title, description, department_id) VALUES ('Alpha', 'Core System Upgrade', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Beta', 'Market Campaign', 2);

INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Refactor DB', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Fix Bugs', 2, 'Open');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (2, 'Social Media', 1, 'Open');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number INT;
ALTER TABLE employees ADD COLUMN security_clearance INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN progress_pct INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

INSERT INTO employees (first_name, last_name, email, active, phone, office_number, security_clearance, contract_type) VALUES ('David', 'Miller', 'david@example.com', TRUE, '555-0101', 101, 2, 'Full-time');
INSERT INTO employees (first_name, last_name, email, active, phone, office_number, security_clearance, contract_type) VALUES ('Eve', 'Davis', 'eve@example.com', TRUE, '555-0102', 102, 1, 'Contractor');
INSERT INTO employees (first_name, last_name, email, active, phone, office_number, security_clearance, contract_type) VALUES ('Frank', 'Wilson', 'frank@example.com', TRUE, '555-0103', 103, 3, 'Full-time');

UPDATE projects SET priority_level = 1, progress_pct = 50, internal_code = 'PROJ-A', risk_score = 10, owner_email = 'alice@example.com' WHERE title = 'Alpha';
UPDATE projects SET priority_level = 2, progress_pct = 20, internal_code = 'PROJ-B', risk_score = 5, owner_email = 'bob@example.com' WHERE title = 'Beta';

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 20, assigned_to = 1, difficulty_rating = 5, notes = 'High complexity' WHERE task_name = 'Refactor DB';
UPDATE project_tasks SET estimated_hours = 10, actual_hours = 0, assigned_to = 2, difficulty_rating = 2, notes = 'Quick fix' WHERE task_name = 'Fix Bugs';
UPDATE project_tasks SET estimated_hours = 100, actual_hours = 10, assigned_to = 3, difficulty_rating = 3, notes = 'Long term' WHERE task_name = 'Social Media';

UPDATE departments SET manager_id = 1, location = 'Building A', region = 'North', cost_center = 'CC-100' WHERE name = 'Engineering';
UPDATE departments SET manager_id = 2, location = 'Building B', region = 'South', cost_center = 'CC-200' WHERE name = 'Marketing';
UPDATE departments SET manager_id = 3, location = 'Building C', region = 'East', cost_center = 'CC-300' WHERE name = 'Human Resources';