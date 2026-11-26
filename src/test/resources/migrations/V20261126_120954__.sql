DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INT,
    due_date TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00);

INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, linkedin_url) VALUES (1, 101, 'Senior Engineer', ARRAY['Java', 'SQL', 'Python'], 'linkedin.com/alice');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, linkedin_url) VALUES (2, 102, 'Marketing Lead', ARRAY['SEO', 'Content'], 'linkedin.com/bob');

INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status) VALUES (501, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status) VALUES (502, 2, 'New Campaign', '2023-06-01', '2023-12-01', 'Planned');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date) VALUES (1001, 501, 'Setup DB', 'Initialize Postgres instances', 1, '2023-02-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date) VALUES (1002, 501, 'Data Sync', 'Sync legacy data', 2, '2023-03-01 12:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN department_id INT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employee_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided';

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 60000.00, '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-06-15', 95000.00, '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (105, 'Edward', 'Norton', 'edward@company.com', '2023-01-20', 88000.00, '555-0103');

INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority_level) VALUES (503, 1, 'AI Research', '2023-09-01', '2024-09-01', 'Active', 5);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority_level) VALUES (504, 2, 'Social Strategy', '2023-10-01', '2024-03-01', 'Active', 3);

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, estimated_hours) VALUES (1003, 503, 'Train Model', 'Setup training cluster', 5, '2023-11-01 17:00:00', 160);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, estimated_hours) VALUES (1004, 504, 'Post Content', 'Weekly updates', 1, '2023-10-15 09:00:00', 10);

UPDATE employees SET salary = salary * 1.05 WHERE hire_date < '2022-01-01';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = priority + 1 WHERE estimated_hours > 100;
UPDATE departments SET budget = budget + 50000 WHERE location = 'New York';
UPDATE employees SET active = FALSE WHERE first_name = 'Bob';

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 501, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 501, 103, 'Junior');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 503, 104, 'Researcher');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (4, 504, 102, 'Coordinator');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (5, 504, 105, 'Specialist');

DELETE FROM project_tasks WHERE estimated_hours < 0;
DELETE FROM employees WHERE first_name = 'Temporary';
DELETE FROM projects WHERE status = 'Cancelled';
DELETE FROM project_members WHERE role = 'Intern';
DELETE FROM employee_profiles WHERE profile_id = 999;