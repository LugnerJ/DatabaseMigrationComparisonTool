DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id),
    location VARCHAR(100)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_id INT REFERENCES departments(dept_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date DATE,
    estimated_hours INT,
    completed_date DATE
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00, 'Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 65000.00, 'Developer');
INSERT INTO departments (dept_id, dept_name, manager_id, location) VALUES (10, 'Engineering', 1, 'New York');
INSERT INTO projects (project_id, project_name, start_date, budget, status, department_id) VALUES (100, 'Migration Alpha', '2023-01-01', 500000.00, 'Active', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date) VALUES (1001, 100, 'Setup Schema', 1, '2023-02-01');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5001, 1001, 2, 'Initial setup complete');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (9001, 100, 2, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 70000.00, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (4, 'David', 'Davis', 'david@company.com', 75000.00, 'Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (5, 'Eve', 'Evans', 'eve@company.com', 80000.00, 'Designer');
INSERT INTO projects (project_id, project_name, start_date, budget, status, department_id) VALUES (101, 'Data Cleanse', '2023-03-01', 200000.00, 'Pending', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date) VALUES (1002, 101, 'Data Normalization', 2, '2023-04-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date) VALUES (1003, 101, 'Validation', 1, '2023-04-15');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5002, 1002, 4, 'Starting data review');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (9002, 101, 4, 'Lead Analyst');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (9003, 101, 5, 'UI Designer');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 70000;
UPDATE projects SET status = 'Completed' WHERE project_id = 100 AND end_date < CURRENT_DATE;
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (6, 'Frank', 'Fischer', 'frank@company.com', 95000.00, 'Architect');
INSERT INTO departments (dept_id, dept_name, manager_id, location) VALUES (20, 'Operations', 6, 'San Francisco');
UPDATE projects SET department_id = 20 WHERE project_name = 'Migration Alpha';
UPDATE task_comments SET comment_text = 'Urgent update required' WHERE task_id = 1001;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE departments SET budget_limit = 1000000.00 WHERE dept_id = 10;
UPDATE departments SET budget_limit = 500000.00 WHERE dept_id = 20;
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (7, 'Grace', 'Green', 'grace@company.com', 55000.00, 'Intern');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (9004, 101, 7, 'Junior Assistant');
COMMIT;