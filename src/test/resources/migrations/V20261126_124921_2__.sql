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
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50)
);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 75000.00, 'D01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 82000.00, 'D02');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Bob', 'Johnson', 'bob.j@corp.com', '2021-06-01', 68000.00, 'D01');

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (101, 'Engineering', 'New York', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (102, 'Marketing', 'San Francisco', 300000.00, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (501, 'Alpha', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (502, 'Beta', '2023-02-01', '2023-11-30', 2, 102);

INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1001, 501, 1, 'Lead', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1002, 502, 2, 'Lead', '2023-02-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1003, 501, 3, 'Support', '2023-01-10');

INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, status) VALUES (9001, 501, 'Setup DB', 'Initial schema creation', 1, '2023-02-01', 'Done');
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, status) VALUES (9002, 501, 'Write Tests', 'Cover edge cases', 3, '2023-03-01', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, status) VALUES (9003, 502, 'Campaign Plan', 'Define target audience', 2, '2023-03-15', 'In Progress');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN work_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;

UPDATE employees SET work_hours = 40 WHERE employee_id = 1;
UPDATE employees SET work_hours = 40 WHERE employee_id = 2;
UPDATE employees SET work_hours = 35 WHERE employee_id = 3;

UPDATE projects SET project_lead_id = 1 WHERE project_id = 501;
UPDATE projects SET project_lead_id = 2 WHERE project_id = 502;

UPDATE project_tasks SET priority_score = 10, estimated_hours = 20 WHERE task_id = 9001;
UPDATE project_tasks SET priority_score = 5, estimated_hours = 40 WHERE task_id = 9002;
UPDATE project_tasks SET priority_score = 8, estimated_hours = 30 WHERE task_id = 9003;