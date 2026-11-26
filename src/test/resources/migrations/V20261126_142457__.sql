DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_user_app;
DROP USER IF EXISTS migration_user_read;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE
);
CREATE USER migration_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_user_read;
INSERT INTO departments (department_id, name, budget, location_code) VALUES (1, 'Engineering', 500000, 'NYC');
INSERT INTO departments (department_id, name, budget, location_code) VALUES (2, 'Sales', 300000, 'SFO');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, 'Tester');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (500, 'Alpha Platform', '2023-01-01', '2023-12-31', 101);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1001, 500, 'Design Phase', '2023-04-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status) VALUES (9001, 500, 'DB Migration', 1, 'In Progress');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date) VALUES (8001, 102, 9001, '2023-05-01');
INSERT INTO departments (department_id, name, budget, location_code) VALUES (3, 'HR', 150000, 'CHI');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-11', 3, 70000, 'HR Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (501, 'Training System', '2023-06-01', '2023-11-01', 103);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status) VALUES (9002, 501, 'Course Creation', 2, 'Pending');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date) VALUES (8002, 103, 9002, '2023-06-05');
INSERT INTO departments (department_id, name, budget, location_code) VALUES (4, 'Marketing', 250000, 'LAX');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (104, 'David', 'Wilson', 'david@company.com', '2022-02-10', 4, 75000, 'Marketer');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (502, 'Campaign X', '2023-07-01', '2023-12-01', 104);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status) VALUES (9003, 502, 'Social Media Post', 3, 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date) VALUES (8003, 104, 9003, '2023-07-10');
INSERT INTO departments (department_id, name, budget, location_code) VALUES (5, 'Support', 200000, 'SEA');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2022-05-20', 5, 65000, 'Support Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (503, 'Ticket System', '2023-08-01', '2023-12-31', 105);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status) VALUES (9004, 503, 'User Ticket Logic', 1, 'New');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date) VALUES (8004, 105, 9004, '2023-08-05');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN due_date_time TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 500;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
DELETE FROM project_assignments WHERE assignment_date < '2023-01-01';
SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE end_date > CURRENT_DATE;
SELECT count(*) FROM project_tasks WHERE status = 'Active';
SELECT d.name, avg(e.salary) FROM departments d JOIN employees e ON d.department_id = e.department_id GROUP BY d.name;
SELECT p.project_name, count(t.task_id) FROM projects p LEFT JOIN project_tasks t ON p.project_id = t.project_id GROUP BY p.project_name;