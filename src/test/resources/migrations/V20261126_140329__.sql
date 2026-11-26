DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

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
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 200000);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000);
INSERT INTO departments VALUES (5, 'Support', 'Building E', 120000);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2019-11-05');
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', 3, 75000, '2022-06-12');
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', 3, 80000, '2023-01-10');

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects VALUES (2, 'Beta', '2023-02-01', '2023-11-30', 'Planning');
INSERT INTO projects VALUES (3, 'Gamma', '2023-03-01', '2024-03-01', 'Active');
INSERT INTO projects VALUES (4, 'Delta', '2023-04-01', '2023-09-30', 'Completed');
INSERT INTO projects VALUES (5, 'Epsilon', '2023-05-01', '2023-10-31', 'On Hold');

INSERT INTO project_tasks VALUES (1001, 1, 'Setup Database', 1, 101);
INSERT INTO project_tasks VALUES (1002, 1, 'Write API', 2, 102);
INSERT INTO project_tasks VALUES (1003, 2, 'Design UI', 1, 101);
INSERT INTO project_tasks VALUES (1004, 3, 'Marketing Plan', 3, 104);
INSERT INTO project_tasks VALUES (1005, 5, 'Research', 2, 105);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Developer', 40);
INSERT INTO project_assignments VALUES (3, 2, 101, 'Consultant', 10);
INSERT INTO project_assignments VALUES (4, 3, 104, 'Manager', 20);
INSERT INTO project_assignments VALUES (5, 5, 105, 'Lead', 30);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN office_count INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billable_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;

UPDATE employees SET middle_name = 'M' WHERE emp_id = 101;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1001;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 1;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'Operations', 'Building F', 300000, 'OPS');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (7, 'Legal', 'Building G', 400000, 'LGL');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (8, 'Finance', 'Building H', 250000, 'FIN');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (9, 'IT', 'Building I', 600000, 'IT');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (10, 'Logistics', 'Building J', 350000, 'LOG');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, active) VALUES (106, 'Frank', 'Miller', 'frank@company.com', 6, 90000, '2023-02-15', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, active) VALUES (107, 'Grace', 'Lee', 'grace@company.com', 7, 110000, '2023-03-20', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, active) VALUES (108, 'Hank', 'Hill', 'hank@company.com', 8, 95000, '2023-04-10', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, active) VALUES (109, 'Ivy', 'Green', 'ivy@company.com', 9, 105000, '2023-05-05', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, active) VALUES (110, 'Jack', 'Frost', 'jack@company.com', 10, 85000, '2023-06-01', TRUE)