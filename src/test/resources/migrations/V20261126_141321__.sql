DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', '2020-01-01', 80000.00, 1, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', '2021-05-15', 75000.00, 1, TRUE);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice@company.com', '2019-08-20', 60000.00, 2, TRUE);

INSERT INTO projects VALUES (1, 'Database Migration', 'Migrate to PostgreSQL', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (2, 'Office Renovation', 'Update interiors', '2023-06-01', '2023-09-01', 'Pending', 2);

INSERT INTO project_tasks VALUES (501, 1, 'Schema Design', '2023-02-01', 1, TRUE);
INSERT INTO project_tasks VALUES (502, 1, 'Data Import', '2023-03-01', 2, FALSE);
INSERT INTO project_tasks VALUES (503, 2, 'Paint Walls', '2023-07-01', 1, FALSE);

INSERT INTO project_assignments VALUES (1001, 101, 501, '2023-01-10', 'Lead Developer');
INSERT INTO project_assignments VALUES (1002, 102, 502, '2023-02-15', 'Database Admin');
INSERT INTO project_assignments VALUES (1003, 103, 503, '2023-06-10', 'Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 501;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 502;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 503;

INSERT INTO departments VALUES (3, 'Sales', 'Building C', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building C', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Support', 'Building D', 80000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (6, 'Operations', 'Building A', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (7, 'R&D', 'Building E', 1000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (8, 'Finance', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (9, 'Logistics', 'Building D', 120000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (10, 'Security', 'Building A', 50000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (104, 'Bob', 'Wilson', 'bob@company.com', '2022-02-01', 55000.00, 3, TRUE, '555-0104', 'Street 1');
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2022-03-01', 58000.00, 4, TRUE, '555-0105', 'Street 2');
INSERT INTO employees VALUES (106, 'Charlie', 'Miller', 'charlie@company.com', '2022-04-01', 52000.00, 5, TRUE, '555-0106', 'Street 3');
INSERT INTO employees VALUES (107, 'Grace', 'Wilson', 'grace@company.com', '2022-05-01', 62000.00, 6, TRUE, '555-0107', 'Street 4');
INSERT INTO employees VALUES (108, 'Hank', 'Moore', 'hank@company.com', '2022-06-01', 90000.00, 7, TRUE, '555-0108', 'Street 5');
INSERT INTO employees VALUES (109, 'Ivy', 'Taylor', 'ivy@company.com', '2022-07-01', 70000.00, 8, TRUE, '555-0109', 'Street 6');
INSERT INTO employees VALUES (110, 'Jack', 'Anderson', 'jack@company.com', '2022-08-01', 50000.00, 9, TRUE, '555-0110', 'Street 7');
INSERT INTO employees VALUES (111, 'Kelly', 'Thomas', 'kelly@company.com', '2022-09-01', 45000.00, 10, TRUE, '555-0111', 'Street 8');

INSERT INTO projects VALUES (3, 'Sales Portal', 'Internal tool', '2023-07-01', '2023-12-01', 'Planning', 3, 2);
INSERT INTO projects VALUES (4, 'Ad Campaign', 'Summer marketing', '2023-06-01', '2023-08-01', 'Active', 4, 1);
INSERT INTO projects VALUES (5, 'Support Desk Upgrade', 'New software', '2023-08-01', '2023-10-01', 'Planning', 5, 3);
INSERT INTO projects VALUES (6, 'Supply Chain Audit', 'Annual review', '2023-09-01', '2023-11-01', 'Planning', 6, 2);
INSERT INTO projects VALUES (7, 'New Product Research', 'Future tech', '2023-01-01', '2024-01-01', 'Active', 7, 1);
INSERT INTO projects VALUES (8, 'Budget Reporting', 'Q3 analysis', '2023-07-01', '2023-09-01', 'Active', 8, 2);
INSERT INTO projects VALUES (9, 'Fleet Management', 'Optimize delivery', '2023-08-01', '2023-12-01', 'Planning', 9, 3);
INSERT INTO projects VALUES (10, 'Security Audit', 'Access review', '2023-09-01', '2023-10-01', 'Planning', 10, 1);