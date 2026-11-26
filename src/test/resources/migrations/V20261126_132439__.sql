DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments VALUES (2, 'Design', 200000.00, 'Building B');

INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'john@example.com', '2020-01-01', 80000.00);
INSERT INTO employees VALUES (2, 1, 'Jane', 'Smith', 'jane@example.com', '2021-06-15', 95000.00);

INSERT INTO projects VALUES (101, 'Core Migration', '2023-01-01', '2023-12-31', 'Active', 2);
INSERT INTO projects VALUES (102, 'UI Overhaul', '2023-03-01', '2023-09-01', 'Planning', 1);

INSERT INTO project_members VALUES (101, 1, 'Developer');
INSERT INTO project_members VALUES (101, 2, 'Lead');
INSERT INTO project_members VALUES (102, 1, 'Lead');

INSERT INTO project_tasks VALUES (1, 101, 1, 'Setup DB', '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (2, 101, 1, 'Create Schemas', '2023-03-01', FALSE);
INSERT INTO project_tasks VALUES (3, 101, 2, 'Review Code', '2023-04-01', FALSE);
INSERT INTO project_tasks VALUES (4, 102, 1, 'Mockups', '2023-04-15', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Building C', 'HR-01');
INSERT INTO departments VALUES (4, 'Sales', 300000.00, 'Building D', 'SL-01');

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE employee_id = 2;

UPDATE projects SET priority = 1, budget_estimate = 50000.00 WHERE project_id = 101;
UPDATE projects SET priority = 2, budget_estimate = 25000.00 WHERE project_id = 102;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 0 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 0 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 60, actual_hours = 10 WHERE task_id = 4;

INSERT INTO employees VALUES (3, 3, 'Alice', 'Brown', 'alice@example.com', '2022-01-10', 60000.00, '555-0303', '201');
INSERT INTO employees VALUES (4, 4, 'Bob', 'Wilson', 'bob@example.com', '2022-02-20', 70000.00, '555-0404', '301');

INSERT INTO projects VALUES (103, 'Global Expansion', '2024-01-01', '2024-12-31', 'Backlog', 2, 1, 500000.00);

INSERT INTO project_tasks VALUES (5, 103, 3, 'Market Research', '2024-02-01', FALSE, 100, 0);
INSERT INTO project_tasks VALUES (6, 103, 4, 'Legal Compliance', '2024-03-01', FALSE, 50, 0);

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 1 WHERE department_id = 1;
UPDATE departments SET floor_number = 1 WHERE department_id = 2;
UPDATE departments SET floor_number = 2 WHERE department_id = 3;
UPDATE departments SET floor_number = 2 WHERE department_id = 4;

GRANT ALL ON TABLE project_tasks TO manager_role;
GRANT ALL ON TABLE projects TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;