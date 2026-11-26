DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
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
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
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
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('IT Support', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 65000);

INSERT INTO projects (title, description, department_id) VALUES ('Alpha', 'Core infrastructure', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Beta', 'Campaign launch', 2);
INSERT INTO projects (title, description, department_id) VALUES ('Gamma', 'Client acquisition', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup Database', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Design', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Draft Content', 2, 15);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Main Office';
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Lead Research', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Meeting Prep', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Social Media Post', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Review', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Performance Tuning', 2, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Client Review', 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Contract Drafting', 1, 12);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Final Signature', 1, 2);

UPDATE employees SET status = 'Full-time' WHERE id = 1;
UPDATE employees SET status = 'Full-time' WHERE id = 2;
UPDATE employees SET status = 'Full-time' WHERE id = 3;
UPDATE employees SET status = 'Part-time' WHERE id = 4;
UPDATE employees SET status = 'Contract' WHERE id = 5;

UPDATE projects SET progress = 50 WHERE id = 1;
UPDATE projects SET progress = 20 WHERE id = 2;
UPDATE projects SET progress = 10 WHERE id = 3;

UPDATE departments SET location = 'North Wing' WHERE id = 1;
UPDATE departments SET location = 'South Wing' WHERE id = 2;
UPDATE departments SET location = 'West Wing' WHERE id = 3;
UPDATE departments SET location = 'East Wing' WHERE id = 4;
UPDATE departments SET location = 'Basement' WHERE id = 5;

UPDATE project_tasks SET due_date = '2024-12-31' WHERE priority = 1;
UPDATE project_tasks SET due_date = '2024-11-30' WHERE priority = 2;
UPDATE project_tasks SET due_date = '2024-10-31' WHERE priority = 3;

ALTER TABLE employees RENAME COLUMN middle_name TO second_name;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE project_tasks RENAME COLUMN task_name TO name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;