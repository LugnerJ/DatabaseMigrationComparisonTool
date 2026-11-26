DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'NYC');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Sales', 'SF');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Marketing', 'CHI');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'HR', 'AUS');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Legal', 'DC');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 88000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 92000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'Bob', 'Davis', 'bob.davis@corp.com', 75000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (105, 'Charlie', 'Miller', 'charlie.miller@corp.com', 105000, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (106, 'Diana', 'Wilson', 'diana.wilson@corp.com', 120000, 5);

INSERT INTO projects (project_id, project_name, start_date, budget, dept_id) VALUES (5001, 'Cloud Migration', '2023-01-10', 500000, 1);
INSERT INTO projects (project_id, project_name, start_date, budget, dept_id) VALUES (5002, 'Market Expansion', '2023-02-15', 300000, 2);
INSERT INTO projects (project_id, project_name, start_date, budget, dept_id) VALUES (5003, 'Brand Refresh', '2023-03-01', 150000, 3);
INSERT INTO projects (project_id, project_name, start_date, budget, dept_id) VALUES (5004, 'HR Policy Rewrite', '2023-04-20', 50000, 4);
INSERT INTO projects (project_id, project_name, start_date, budget, dept_id) VALUES (5005, 'Compliance Audit', '2023-05-10', 80000, 5);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10001, 5001, 'Database setup', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10002, 5001, 'API integration', 2, 80);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10003, 5002, 'Sales research', 1, 120);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10004, 5003, 'Social media assets', 3, 30);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10005, 5005, 'Legal review', 1, 60);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assignment_date) VALUES (20001, 101, 10001, 'Lead Dev', '2023-01-12');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assignment_date) VALUES (20002, 102, 10002, 'Backend Dev', '2023-01-15');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assignment_date) VALUES (20003, 103, 10003, 'Analyst', '2023-02-18');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assignment_date) VALUES (20004, 104, 10004, 'Designer', '2023-03-05');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assignment_date) VALUES (20005, 106, 10005, 'Compliance Officer', '2023-05-12');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;