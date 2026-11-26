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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    status VARCHAR(20),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000);
INSERT INTO employees VALUES (4, 'David', 'Davis', 'david@company.com', '2022-07-19', 65000);
INSERT INTO employees VALUES (5, 'Eve', 'Evans', 'eve@company.com', '2018-05-12', 88000);

INSERT INTO departments VALUES (101, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (102, 'Marketing', 'Building B', 300000);
INSERT INTO departments VALUES (103, 'Sales', 'Building C', 400000);

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (2, 'Beta', '2023-02-01', '2023-11-30', 102);
INSERT INTO projects VALUES (3, 'Gamma', '2023-03-01', '2024-01-15', 101);

INSERT INTO project_members VALUES (1, 1, 1, 'Lead');
INSERT INTO project_members VALUES (2, 1, 2, 'Developer');
INSERT INTO project_members VALUES (3, 2, 3, 'Manager');
INSERT INTO project_members VALUES (4, 3, 4, 'Support');
INSERT INTO project_members VALUES (5, 3, 5, 'Consultant');

INSERT INTO project_tasks VALUES (1, 1, 'Initial Database Setup', 1, 'Completed');
INSERT INTO project_tasks VALUES (2, 1, 'API Development', 2, 'In Progress');
INSERT INTO project_tasks VALUES (3, 2, 'Market Research', 1, 'Completed');
INSERT INTO project_tasks VALUES (4, 2, 'Social Media Campaign', 3, 'Pending');
INSERT INTO project_tasks VALUES (5, 3, 'Requirement Gathering', 1, 'Completed');
INSERT INTO project_tasks VALUES (6, 3, 'Design Prototype', 2, 'In Progress');

INSERT INTO employees VALUES (6, 'Frank', 'Fischer', 'frank@company.com', '2023-08-01', 75000);
INSERT INTO employees VALUES (7, 'Grace', 'Green', 'grace@company.com', '2023-09-01', 80000);
INSERT INTO employees VALUES (8, 'Hank', 'Hill', 'hank@company.com', '2023-10-01', 70000);
INSERT INTO employees VALUES (9, 'Ivy', 'Irving', 'ivy@company.com', '2023-11-01', 90000);
INSERT INTO employees VALUES (10, 'Jack', 'Jackson', 'jack@company.com', '2023-12-01', 60000);

INSERT INTO departments VALUES (104, 'HR', 'Building D', 150000);
INSERT INTO departments VALUES (105, 'Finance', 'Building E', 250000);

INSERT INTO projects VALUES (4, 'Delta', '2024-01-01', '2024-06-30', 104);
INSERT INTO projects VALUES (5, 'Epsilon', '2024-02-01', '2024-08-31', 105);

INSERT INTO project_members VALUES (6, 4, 6, 'HR Specialist');
INSERT INTO project_members VALUES (7, 4, 7, 'Recruiter');
INSERT INTO project_members VALUES (8, 5, 8, 'Accountant');
INSERT INTO project_members VALUES (9, 5, 9, 'Auditor');
INSERT INTO project_members VALUES (10, 5, 10, 'Analyst');

INSERT INTO project_tasks VALUES (7, 4, 'Policy Update', 1, 'Pending');
INSERT INTO project_tasks VALUES (8, 4, 'Staff Training', 2, 'Pending');
INSERT INTO project_tasks VALUES (9, 5, 'Year End Review', 1, 'Pending');
INSERT INTO project_tasks VALUES (10, 5, 'Tax Reporting', 1, 'Pending');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(200);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_members ADD COLUMN assigned_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;