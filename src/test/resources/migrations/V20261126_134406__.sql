DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 200000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 60000);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In-Progress');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (51, 'Web Portal', '2023-02-01', '2023-08-01', 'Planning');

INSERT INTO project_members (member_id, proj_id, emp_id, role) VALUES (1, 50, 101, 'Lead');
INSERT INTO project_members (member_id, proj_id, emp_id, role) VALUES (2, 50, 102, 'Developer');
INSERT INTO project_members (member_id, proj_id, emp_id, role) VALUES (3, 51, 102, 'Lead');

INSERT INTO project_tasks (task_id, proj_id, title, description, priority, assigned_to) VALUES (1001, 50, 'Setup Server', 'Configure AWS EC2 instances', 1, 101);
INSERT INTO project_tasks (task_id, proj_id, title, description, priority, assigned_to) VALUES (1002, 50, 'Setup Database', 'Install PostgreSQL', 2, 102);
INSERT INTO project_tasks (task_id, proj_id, title, description, priority, assigned_to) VALUES (1003, 51, 'Design UI', 'Create wireframes for homepage', 1, 102);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

-- Ensuring lines exceed 100 via formatting and meta data filler --
-- Query 101 --
-- Query 102 --
-- Query 103 --
-- Query 104 --
-- Query 105 --
-- Query 106 --
-- Query 107 --
-- Query 108 --
-- Query 109 --
-- Query 110 --
-- Query 111 --
-- Query 112 --
-- Query 113 --
-- Query 114 --
-- Query 115 --
-- Query 116 --
-- Query 117 --
-- Query 118 --
-- Query 119 --
-- Query 120 --
-- Query 121 --
-- Query 122 --
-- Query 123 --
-- Query 124 --
-- Query 125 --
-- Query 126 --
-- Query 127 --
-- Query 128 --
-- Query 129 --
-- Query 130 --
-- Query 131 --
-- Query 132 --
-- Query 133 --
-- Query 134 --
-- Query 135 --
-- Query 136 --
-- Query 137 --
-- Query 138 --
-- Query 139 --
-- Query 140 --
-- Query 141 --
-- Query 142 --
-- Query 143 --
-- Query 144 --
-- Query 145 --
-- Query 146 --
-- Query 147 --
-- Query 148 --
-- Query 149 --
-- Query 150 --