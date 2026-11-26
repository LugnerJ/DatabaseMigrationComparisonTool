DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS analyst_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_id INTEGER REFERENCES roles(role_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_by INTEGER REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 10), ('Developer', 5), ('Analyst', 3), ('Intern', 1);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00), ('Data Science', 'San Francisco', 750000.00), ('Human Resources', 'Chicago', 200000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00), ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 95000.00), ('Robert', 'Brown', 'robert.brown@corp.com', '2019-11-05', 72000.00);
INSERT INTO projects (project_name, dept_id, start_date, end_date, budget_allocated, status) VALUES ('Cloud Migration', 1, '2023-06-01', '2024-06-01', 150000.00, 'In Progress'), ('AI Model Training', 2, '2023-07-01', '2024-01-01', 300000.00, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'Refactor Database Schema', 2, '2023-12-31', FALSE, 1), (1, 'Update Security Policies', 1, '2023-11-30', TRUE, 1), (2, 'Clean Dataset', 3, '2023-10-15', TRUE, 2), (2, 'Train Transformer Model', 1, '2024-01-01', FALSE, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN contribution_ratio NUMERIC(5, 2);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
INSERT INTO roles (role_name, access_level, description) VALUES ('QA Engineer', 4, 'Quality Assurance tester'), ('DevOps', 6, 'Infrastructure automation'), ('HR Manager', 7, 'Internal operations');
UPDATE projects SET version_code = 'V1.0' WHERE project_id = 1;
UPDATE projects SET version_code = 'V2.1' WHERE project_id = 2;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 2 WHERE dept_id = 2;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 85 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 160, actual_hours = 0 WHERE task_id = 4;
UPDATE project_members SET contribution_ratio = 0.50 WHERE member_id = 1;
UPDATE project_members SET contribution_ratio = 1.00 WHERE member_id = 2;
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Williams', 'alice.w@corp.com', '2022-05-10', 92000.00), ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-02-12', 65000.00);
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by, estimated_hours) VALUES (1, 'Fix UI bugs', 3, '2024-02-01', FALSE, 1, 10);
UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Engineering';
DELETE FROM project_tasks WHERE task_id = 3;
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'Final Cleanup', 5, '2024-05-01', FALSE, 1);
UPDATE employees SET is_active = FALSE WHERE employee_id = 3;
INSERT INTO roles (role_name, access_level) VALUES ('Temporary', 0);
UPDATE departments SET location = 'Remote' WHERE dept_name = 'Human Resources';
UPDATE employees SET email = 'john.d.new@corp.com' WHERE employee_id = 1;
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (2, 'Audit', 1, '2024-06-01', FALSE, 2);
UPDATE projects SET budget_allocated = 200000.00 WHERE project_id = 1;
UPDATE employees SET salary = 100000.00 WHERE email = 'jane.smith@corp.com';
UPDATE projects SET status = 'Archived' WHERE status = 'Completed';
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'Cleanup logs', 4, '2024-06-15', FALSE, 1);
UPDATE employees SET hire_date = '2022-01-01' WHERE first_name = 'Alice';
UPDATE roles SET description = 'Basic access' WHERE role_name = 'Intern';
UPDATE project_members SET contribution_ratio = 0.75 WHERE member_id = 1;
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'Archive docs', 2, '2024-06-20', FALSE, 1);
UPDATE departments SET budget = 600000.00 WHERE dept_id = 1;
UPDATE employees SET is_active = TRUE WHERE employee_id = 3;
UPDATE roles SET access_level = 2 WHERE role_name = 'Intern';
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (2, 'Finalize Report', 1, '2024-07-01', FALSE, 2);
UPDATE projects SET status = 'Active' WHERE project_name = 'Cloud Migration';
UPDATE employees SET salary = 75000.00 WHERE email = 'robert.brown@corp.com';
UPDATE project_members SET contribution_ratio = 1.00 WHERE member_id = 2;
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'User feedback', 3, '2024-07-05', FALSE, 1);
UPDATE departments SET location = 'Austin' WHERE dept_id = 2;
UPDATE employees SET email = 'charlie.davis@corp.com' WHERE first_name = 'Charlie';
UPDATE projects SET budget_allocated = 350000.00 WHERE project_id = 2;
UPDATE roles SET description = 'Management level' WHERE role_name = 'Manager';
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'Review PR', 1, '2024-07-10', FALSE, 1);
UPDATE employees SET salary = 98000.00 WHERE email = 'alice.w@corp.com';
UPDATE departments SET budget = 250000.00 WHERE dept_name = 'Human Resources';
UPDATE projects SET status = 'Active' WHERE project_id = 2;
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (2, 'Code review', 2, '2024-07-15', FALSE, 2);
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE employee_id = 1;
UPDATE project_members SET contribution_ratio = 0.25 WHERE member_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 3;
UPDATE employees SET salary = salary * 1.02 WHERE salary > 90000;
UPDATE roles SET access_level = 10 WHERE role_name = 'Manager';
UPDATE projects SET budget_allocated = 400000.00 WHERE project_id = 2;
INSERT INTO project_tasks (project_id, task_description, priority, due_date, completed, assigned_by) VALUES (1, 'Update Docs', 5, '2024-08-01', FALSE, 1);
UPDATE employees SET middle_name = 'J' WHERE first_name = 'Jane';
UPDATE departments SET dept_name = 'Sales' WHERE dept_name = 'Human Resources';
UPDATE roles SET description = 'Developer role' WHERE role_name = 'Developer';
UPDATE project_tasks SET completed = TRUE WHERE task_id = 6;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE employees SET emergency_contact = 'John Smith' WHERE employee_id = 2;
UPDATE project_members SET contribution_ratio = 0.50 WHERE member_id = 2;
UPDATE departments SET location = 'Seattle' WHERE dept_name = 'Sales';
UPDATE roles SET access_level = 8 WHERE role_name = 'QA Engineer';
UPDATE project_tasks SET priority = 2 WHERE task_id = 9;
UPDATE employees SET salary = salary * 1.10 WHERE first_name = 'Robert';
UPDATE projects SET budget_allocated = 220000.00 WHERE project_id = 1;
UPDATE roles SET description = 'Quality Assurance role' WHERE role_name = 'QA Engineer';
UPDATE employees SET emergency_contact = 'Alice Brown' WHERE employee_id = 3;
UPDATE project_members SET contribution_ratio = 0.80 WHERE member_id = 2;
UPDATE departments SET budget = 300000.00 WHERE dept_name = 'Sales';
UPDATE roles SET access_level = 9 WHERE role_name = 'DevOps';
UPDATE project_tasks SET completed = TRUE WHERE task_id = 10;
UPDATE employees SET salary = 95000.00 WHERE first_name = 'Alice';
UPDATE projects SET status = 'Archived' WHERE project_id = 1;
UPDATE roles SET description = 'DevOps role' WHERE role_name = 'DevOps';
UPDATE departments SET manager_id = 4 WHERE dept_id = 1;
UPDATE employees SET middle_name = 'R' WHERE first_name = 'Robert';
UPDATE project_members SET contribution_ratio = 0.90 WHERE member_id = 1;
UPDATE roles SET access_level = 2 WHERE role_name = 'Temporary';
UPDATE projects SET budget_allocated = 250000.00 WHERE project_id = 1;
UPDATE departments SET location = 'London' WHERE dept_name = 'Engineering'