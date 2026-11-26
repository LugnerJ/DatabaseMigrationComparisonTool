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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000.00);

INSERT INTO departments (department_name, manager_id, budget, location_code) VALUES ('Engineering', 1, 500000.00, 'NYC');
INSERT INTO departments (department_name, manager_id, budget, location_code) VALUES ('Research', 2, 300000.00, 'SFO');

INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-15', 'In-Progress');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('AI Research', 2, '2023-03-01', 'Planned');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 3, 'Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 3, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Configure Load Balancer', 2);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date DATE;

INSERT INTO employees (first_name, last_name, email, salary, phone_number, office_room) VALUES ('David', 'Wilson', 'david@company.com', 65000.00, '555-0101', 'A101');
INSERT INTO employees (first_name, last_name, email, salary, phone_number, office_room) VALUES ('Eve', 'Davis', 'eve@company.com', 72000.00, '555-0102', 'A102');

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, estimated_completion_date) VALUES (2, 2, 'Data Cleaning', 3, '2024-12-31');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, estimated_completion_date) VALUES (2, 2, 'Model Training', 1, '2025-06-30');

UPDATE departments SET budget = budget + 50000 WHERE department_name = 'Engineering';

INSERT INTO employees (first_name, last_name, email, salary, phone_number, office_room) VALUES ('Frank', 'Miller', 'frank@company.com', 55000.00, '555-0103', 'B201');
INSERT INTO employees (first_name, last_name, email, salary, phone_number, office_room) VALUES ('Grace', 'Taylor', 'grace@company.com', 58000.00, '555-0104', 'B202');

UPDATE project_tasks SET priority = 2 WHERE priority = 3;

INSERT INTO projects (project_name, department_id, start_date, status, estimated_hours) VALUES ('Office Renovation', 1, '2024-01-01', 'Pending', 200);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;

UPDATE employees SET phone_number = '555-9999' WHERE employee_id = 1;
UPDATE employees SET office_room = 'Suite 500' WHERE employee_id = 2;

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 4, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 5, 'Coordinator');

UPDATE projects SET estimated_hours = 150 WHERE project_name = 'Cloud Migration';
UPDATE projects SET estimated_hours = 500 WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, estimated_completion_date) VALUES (3, 5, 'Select Paint', 4, '2024-02-01');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, estimated_completion_date) VALUES (3, 5, 'Hire Contractors', 2, '2024-03-01');

UPDATE departments SET internal_code = 'ENG01' WHERE department_name = 'Engineering';
UPDATE departments SET internal_code = 'RES01' WHERE department_name = 'Research';

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Henry', 'Ford', 'henry@company.com', 95000.00);

UPDATE projects SET status = 'Active' WHERE status = 'In-Progress';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 6, 'Final Audit', 1);

UPDATE employees SET is_active = FALSE WHERE email = 'bob@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 2, 'Review Results', 2);

UPDATE departments SET budget = budget - 10000 WHERE department_name = 'Research';

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 6, 'Senior Analyst');

UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 1;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'White', 'ivy@company.com', 48000.00);

UPDATE projects SET status = 'Delayed' WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 7, 'Buy Furniture', 3);

UPDATE employees SET salary = 100000 WHERE email = 'alice@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 6, 'Update Docs', 3);

UPDATE departments SET manager_id = 6 WHERE department_name = 'Engineering';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Write Report', 2);

UPDATE projects SET estimated_hours = 600 WHERE project_name = 'AI Research';

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Black', 'jack@company.com', 52000.00);

UPDATE project_tasks SET priority = 1 WHERE priority = 2 AND project_id = 1;

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 8, 'Assistant');

UPDATE employees SET is_active = FALSE WHERE email = 'charlie@company.com';

UPDATE projects SET estimated_hours = 300 WHERE project_name = 'Office Renovation';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Floor Plan', 2);

UPDATE departments SET budget = 600000 WHERE department_name = 'Engineering';

UPDATE employees SET salary = 70000 WHERE email = 'david@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 4, 'Test API', 1);

UPDATE projects SET status = 'Active' WHERE project_name = 'Office Renovation';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 6, 'Finalize Model', 1);

UPDATE employees SET phone_number = '555-1111' WHERE email = 'eve@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Prepare Data', 2);

UPDATE projects SET estimated_hours = 120 WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Electrical', 3);

UPDATE departments SET internal_code = 'OFF01' WHERE department_name = 'Engineering';

UPDATE employees SET salary = 60000 WHERE email = 'frank@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'DevOps Cleanup', 4);

UPDATE projects SET status = 'Completed' WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 6, 'Documentation', 3);

UPDATE employees SET office_room = 'Suite 100' WHERE email = 'grace@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Plumbing', 2);

UPDATE departments SET budget = 250000 WHERE department_name = 'Research';

UPDATE employees SET salary = 110000 WHERE email = 'henry@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 2, 'Peer Review', 2);

UPDATE projects SET estimated_hours = 650 WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Network', 1);

UPDATE employees SET is_active = TRUE WHERE email = 'charlie@company.com';

UPDATE project_tasks SET priority = 5 WHERE task_id = 5;

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 3, 'Patching', 2);

UPDATE projects SET status = 'Active' WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Cleanup', 3);

UPDATE departments SET internal_code = 'RES02' WHERE department_name = 'Research';

UPDATE employees SET phone_number = '555-8888' WHERE email = 'ivy@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Wall Paint', 3);

UPDATE projects SET estimated_hours = 180 WHERE project_name = 'Office Renovation';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Hardening', 1);

UPDATE employees SET salary = 55000 WHERE email = 'jack@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 6, 'Deploy', 1);

UPDATE departments SET budget = 550000 WHERE department_name = 'Engineering';

UPDATE projects SET status = 'Completed' WHERE project_name = 'Office Renovation';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Lighting', 2);

UPDATE employees SET office_room = 'Suite 200' WHERE email = 'frank@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 6, 'Post-Mortem', 4);

UPDATE projects SET estimated_hours = 700 WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 2, 'Maintenance', 3);

UPDATE employees SET phone_number = '555-7777' WHERE email = 'charlie@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Signage', 4);

UPDATE departments SET internal_code = 'GEN01' WHERE department_name = 'Research';

UPDATE employees SET salary = 62000 WHERE email = 'grace@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 3, 'Security Scan', 1);

UPDATE projects SET status = 'Active' WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Optimization', 2);

UPDATE employees SET is_active = FALSE WHERE email = 'ivy@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Inspection', 1);

UPDATE departments SET budget = 280000 WHERE department_name = 'Research';

UPDATE employees SET office_room = 'Suite 300' WHERE email = 'henry@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Documentation', 3);

UPDATE projects SET estimated_hours = 750 WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 6, 'Testing', 2);

UPDATE employees SET salary = 58000 WHERE email = 'jack@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Cleanup', 5);

UPDATE departments SET internal_code = 'OFF02' WHERE department_name = 'Engineering';

UPDATE employees SET phone_number = '555-6666' WHERE email = 'alice@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 3, 'Client Meeting', 2);

UPDATE projects SET status = 'Completed' WHERE project_name = 'AI Research';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 2, 'Archive', 4);

UPDATE employees SET is_active = TRUE WHERE email = 'ivy@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Key Handoff', 1);

UPDATE departments SET budget = 575000 WHERE department_name = 'Engineering';

UPDATE employees SET office_room = 'Suite 400' WHERE email = 'david@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 6, 'Cleanup', 5);

UPDATE projects SET estimated_hours = 200 WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Final Report', 1);

UPDATE employees SET salary = 115000 WHERE email = 'henry@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Walkthrough', 2);

UPDATE departments SET internal_code = 'RES03' WHERE department_name = 'Research';

UPDATE employees SET phone_number = '555-5555' WHERE email = 'bob@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Archive Files', 4);

UPDATE projects SET status = 'Completed' WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 6, 'Server Decomm', 3);

UPDATE employees SET is_active = TRUE WHERE email = 'bob@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Review', 3);

UPDATE departments SET budget = 600000 WHERE department_name = 'Engineering';

UPDATE employees SET office_room = 'Suite 600' WHERE email = 'charlie@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 3, 'Closeout', 1);

UPDATE projects SET estimated_hours = 210 WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Meeting', 2);

UPDATE employees SET salary = 63000 WHERE email = 'jack@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Final Signoff', 1);

UPDATE departments SET internal_code = 'OFF03' WHERE department_name = 'Engineering';

UPDATE employees SET phone_number = '555-4444' WHERE email = 'frank@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Delete Temp', 5);

UPDATE projects SET status = 'Completed' WHERE project_name = 'Office Renovation';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 2, 'Closeout', 1);

UPDATE employees SET is_active = FALSE WHERE email = 'bob@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 8, 'Warranty', 4);

UPDATE departments SET budget = 300000 WHERE department_name = 'Research';

UPDATE employees SET office_room = 'Suite 700' WHERE email = 'grace@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 3, 'Unlock', 3);

UPDATE projects SET estimated_hours = 220 WHERE project_name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Finalize', 1);

UPDATE employees SET salary = 64000 WHERE email = 'jack@company.com';

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Release', 2);

UPDATE departments SET internal_code = 'RES04' WHERE department_name = 'Research'