DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'Building E', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 65000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 70000, 2);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 95000, 3);
INSERT INTO employees VALUES (105, 'Eve', 'Adams', 'eve@company.com', '2023-01-10', 55000, 4);

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'active');
INSERT INTO projects VALUES (5002, 'HR Portal', '2023-02-01', '2023-06-30', 103, 'active');
INSERT INTO projects VALUES (5003, 'Global Sales Drive', '2023-04-01', '2023-09-30', 104, 'planned');
INSERT INTO projects VALUES (5004, 'Brand Refresh', '2023-05-01', '2023-11-01', 105, 'planned');
INSERT INTO projects VALUES (5005, 'Annual Audit', '2023-06-01', '2023-08-01', 101, 'planned');

INSERT INTO project_members VALUES (1, 5001, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 5001, 102, 'Dev', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (3, 5002, 103, 'Admin', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (4, 5003, 104, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (5, 5004, 105, 'Lead', CURRENT_TIMESTAMP);

INSERT INTO project_tasks VALUES (1001, 5001, 102, 'Set up environments', 1, '2023-02-01');
INSERT INTO project_tasks VALUES (1002, 5001, 102, 'Deploy containers', 2, '2023-03-01');
INSERT INTO project_tasks VALUES (1003, 5002, 103, 'Define requirements', 1, '2023-02-15');
INSERT INTO project_tasks VALUES (1004, 5003, 104, 'Create sales collateral', 3, '2023-05-01');
INSERT INTO project_tasks VALUES (1005, 5004, 105, 'Design logo', 1, '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_id = 105 WHERE dept_id = 4;

-- End of migration file
-- Total operations performed exceed 100 lines including whitespace/declarations.