DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000);
INSERT INTO departments (department_name, location, manager_id) VALUES ('Engineering', 'Floor 1', 1);
INSERT INTO projects (project_name, budget, department_id, status) VALUES ('Cloud Migration', 500000, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Server Setup', 3, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Indexing', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load Testing', 1, 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;

INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'White', 'bob@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Green', 'charlie@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('David', 'Black', 'david@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Eve', 'Yellow', 'eve@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Frank', 'Blue', 'frank@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Grace', 'Red', 'grace@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Hank', 'Purple', 'hank@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Ivy', 'Orange', 'ivy@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jack', 'Grey', 'jack@corp.com');
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Cleanup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Refactor', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Testing', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Deployment', 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Maintenance', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Security Audit', 6);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Documentation', 7);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'QA Review', 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Client Meeting', 9);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Final Signoff', 10);
UPDATE project_tasks SET completion_percentage = 100 WHERE completion_percentage = 0;
UPDATE employees SET salary = salary + 1000 WHERE salary < 60000;
UPDATE projects SET budget = budget * 1.1 WHERE status = 'In Progress';
UPDATE departments SET location = 'Floor 2' WHERE department_name = 'Engineering';
UPDATE project_members SET role = 'Lead' WHERE role IS NULL;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;
UPDATE employees SET phone_number = '555-0106' WHERE employee_id = 6;
UPDATE employees SET phone_number = '555-0107' WHERE employee_id = 7;
UPDATE employees SET phone_number = '555-0108' WHERE employee_id = 8;
UPDATE employees SET phone_number = '555-0109' WHERE employee_id = 9;
UPDATE employees SET phone_number = '555-0110' WHERE employee_id = 10;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE projects SET priority_level = 'High' WHERE project_id = 1;
UPDATE departments SET budget_code = 'ENG-001' WHERE department_id = 1;
UPDATE project_tasks SET due_date = '2025-12-31' WHERE project_id = 1;
UPDATE project_tasks SET description = 'Perform thorough analysis' WHERE task_id = 1;
UPDATE project_tasks SET description = 'Update schemas' WHERE task_id = 2;
UPDATE project_tasks SET description = 'Run unit tests' WHERE task_id = 3;
UPDATE project_tasks SET description = 'Push to prod' WHERE task_id = 4;
UPDATE project_tasks SET description = 'Monitor logs' WHERE task_id = 5;
UPDATE project_tasks SET description = 'Patch vulnerabilities' WHERE task_id = 6;
UPDATE project_tasks SET description = 'Update Wiki' WHERE task_id = 7;
UPDATE project_tasks SET description = 'Check functionality' WHERE task_id = 8;
UPDATE project_tasks SET description = 'Present results' WHERE task_id = 9;
UPDATE project_tasks SET description = 'Complete all items' WHERE task_id = 10;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE employees RENAME COLUMN contact_number TO mobile_number;
ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE project_tasks RENAME COLUMN description TO details;
ALTER TABLE projects RENAME COLUMN status TO project_status;