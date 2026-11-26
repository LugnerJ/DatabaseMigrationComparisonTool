DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    dept_owner_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 85000.00, 1, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2021-03-10', 75000.00, 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2019-06-20', 65000.00, 2, 'Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, dept_owner_id) VALUES (5001, 'Migration Alpha', '2023-01-01', '2023-12-31', 'Ongoing', 100000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, dept_owner_id) VALUES (5002, 'Campaign X', '2023-02-01', '2023-06-01', 'Completed', 50000.00, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role, assigned_date) VALUES (1, 5001, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, emp_id, role, assigned_date) VALUES (2, 5001, 102, 'Support', '2023-01-10');
INSERT INTO project_members (member_id, project_id, emp_id, role, assigned_date) VALUES (3, 5002, 103, 'Lead', '2023-02-01');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, is_completed) VALUES (9001, 5001, 'Database Design', 1, 101, '2023-03-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, is_completed) VALUES (9002, 5001, 'API Integration', 2, 102, '2023-05-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, is_completed) VALUES (9003, 5002, 'Market Research', 1, 103, '2023-04-01', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET sponsor_name = 'John Doe' WHERE project_id = 5001;
UPDATE projects SET sponsor_name = 'Jane Roe' WHERE project_id = 5002;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;

ALTER TABLE employees RENAME COLUMN salary TO base_compensation;
ALTER TABLE projects RENAME COLUMN budget_allocated TO total_funding;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, base_compensation, dept_id, job_title, phone_number) VALUES (104, 'David', 'Miller', 'd.miller@corp.com', '2023-08-01', 90000.00, 1, 'Architect', '555-0999');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, base_compensation, dept_id, job_title, phone_number) VALUES (105, 'Eve', 'White', 'e.white@corp.com', '2023-09-01', 60000.00, 3, 'HR Specialist', '555-0888');

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 9001;
UPDATE project_tasks SET estimated_hours = 120, actual_hours = 0 WHERE task_id = 9002;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20 WHERE task_id = 9003;

ALTER TABLE employees ALTER COLUMN base_compensation SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN total_funding SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;

INSERT INTO project_tasks (task_id, project_id, summary, priority, assigned_to, due_date, is_completed, estimated_hours) VALUES (9004, 5001, 'Documentation', 3, 102, '2023-11-01', FALSE, 15);
INSERT INTO project_tasks (task_id, project_id, summary, priority, assigned_to, due_date, is_completed, estimated_hours) VALUES (9005, 5002, 'Final Report', 2, 103, '2023-06-01', TRUE, 10);