DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INT,
    location VARCHAR(200),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INT,
    is_urgent BOOLEAN
);

ALTER TABLE projects ADD CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id);
ALTER TABLE project_members ADD CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_members ADD CONSTRAINT fk_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_task_proj FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_task_emp FOREIGN KEY (assigned_to) REFERENCES employees(employee_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-15', 82000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, location, budget) VALUES (10, 'Engineering', 1, 'Building A', 500000.00);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status, priority) VALUES (101, 'Cloud Migration', 10, '2023-01-01', '2024-01-01', 'In Progress', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) VALUES (1001, 101, 2, 'Setup AWS environment', '2023-12-01 17:00:00', 50, TRUE);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 3, 'Alice', 'Brown', 'alice.brown@corp.com', '2022-02-20', 68000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 4, 'Bob', 'Wilson', 'bob.wilson@corp.com', '2022-03-10', 71000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 5, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2022-04-05', 69000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 6, 'Diana', 'Evans', 'diana.evans@corp.com', '2022-05-12', 72000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 6);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 7, 'Frank', 'Garcia', 'frank.garcia@corp.com', '2022-06-18', 70000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 7);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 8, 'Grace', 'Harris', 'grace.harris@corp.com', '2022-07-25', 73000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 8);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 9, 'Henry', 'Irving', 'henry.irving@corp.com', '2022-08-30', 74000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 9);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 10, 'Ivy', 'Jones', 'ivy.jones@corp.com', '2022-09-05', 75000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 10);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 11, 'Jack', 'King', 'jack.king@corp.com', '2022-10-10', 76000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 11);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) SELECT 12, 'Kelly', 'Lewis', 'kelly.lewis@corp.com', '2022-11-15', 77000.00 WHERE NOT EXISTS (SELECT 1 FROM employees WHERE employee_id = 12);
INSERT INTO departments (dept_id, dept_name, manager_id, location, budget) SELECT 20, 'Marketing', 2, 'Building B', 250000.00 WHERE NOT EXISTS (SELECT 1 FROM departments WHERE dept_id = 20);
INSERT INTO departments (dept_id, dept_name, manager_id, location, budget) SELECT 30, 'Sales', 3, 'Building C', 300000.00 WHERE NOT EXISTS (SELECT 1 FROM departments WHERE dept_id = 30);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status, priority) SELECT 102, 'Brand Refresh', 20, '2023-02-01', '2024-02-01', 'Planned', 2 WHERE NOT EXISTS (SELECT 1 FROM projects WHERE project_id = 102);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status, priority) SELECT 103, 'Q4 Sales Drive', 30, '2023-10-01', '2023-12-31', 'Active', 1 WHERE NOT EXISTS (SELECT 1 FROM projects WHERE project_id = 103);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1002, 102, 4, 'Logo design', '2023-11-15 12:00:00', 80, FALSE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1002);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1003, 103, 5, 'Client outreach', '2023-12-20 09:00:00', 20, TRUE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1003);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1004, 101, 6, 'Database audit', '2023-12-25 10:00:00', 10, FALSE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1004);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1005, 102, 7, 'Market research', '2023-11-20 14:00:00', 45, FALSE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1005);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1006, 103, 8, 'Contract drafting', '2023-12-15 16:00:00', 60, TRUE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1006);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1007, 101, 9, 'API documentation', '2023-12-28 11:00:00', 5, FALSE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1007);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1008, 102, 10, 'Social media campaign', '2023-12-05 08:00:00', 30, FALSE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1008);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1009, 103, 11, 'Email marketing', '2023-12-10 09:00:00', 70, FALSE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1009);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage, is_urgent) SELECT 1010, 101, 12, 'Security patch', '2023-12-30 18:00:00', 0, TRUE WHERE NOT EXISTS (SELECT 1 FROM project_tasks WHERE task_id = 1010);
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1, 101, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (2, 101, 2, 'Dev', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (3, 102, 4, 'Designer', '2023-02-10');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (4, 103, 5, 'Sales Exec', '2023-10-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (5, 101, 6, 'Analyst', '2023-06-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (6, 102, 7, 'Consultant', '2023-07-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (7, 103, 8, 'Legal', '2023-08-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (8, 101, 9, 'QA', '2023-09-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (9, 102, 10, 'Marketing Lead', '2023-10-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (10, 103, 11, 'Sales Lead', '2023-11-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (11, 101, 12, 'DevSecOps', '2023-12-01');