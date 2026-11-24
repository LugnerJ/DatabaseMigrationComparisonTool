DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT, UPDATE ON project_tasks TO team_lead;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000, 'Active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'Migrate all servers to AWS');
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority, description) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 2, 2, 'New brand identity launch');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Setup', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'API Development', 1, '2023-03-01', 120);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Logo Design', 2, '2023-06-15', 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Social Media Campaign', 2, '2023-07-01', 60);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'Planned';
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET status = 'In Progress' WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 1, 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Bob', 'White', 'bob.white@corp.com', 2, 70000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 1, 80000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('David', 'Black', 'david.black@corp.com', 2, 65000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Eve', 'Blue', 'eve.blue@corp.com', 1, 90000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Frank', 'Yellow', 'frank.yellow@corp.com', 2, 72000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Grace', 'Purple', 'grace.purple@corp.com', 1, 88000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Hank', 'Gray', 'hank.gray@corp.com', 2, 68000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Ivy', 'Cyan', 'ivy.cyan@corp.com', 1, 92000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Jack', 'Gold', 'jack.gold@corp.com', 2, 71000, 'Active');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Documentation', 3, '2023-04-01', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Testing', 3, '2023-05-01', 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Press Release', 4, '2023-07-15', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Client Presentation', 4, '2023-08-01', 25);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 2;
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Karen', 'Rose', 'karen.rose@corp.com', 1, 98000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Liam', 'Leaf', 'liam.leaf@corp.com', 2, 62000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Mia', 'Moon', 'mia.moon@corp.com', 1, 96000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Noah', 'Night', 'noah.night@corp.com', 2, 64000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Olivia', 'Ocean', 'olivia.ocean@corp.com', 1, 94000, 'Active');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'QA Review', 11, '2023-06-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Production Deployment', 13, '2023-07-01', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Draft Copy', 12, '2023-08-15', 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Final Review', 14, '2023-08-25', 10);
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 6;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 7;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 8;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 9;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 10;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 11;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 12;