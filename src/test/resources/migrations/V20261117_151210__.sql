DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE tasks ADD COLUMN assigned_to INT;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN author_id INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2023-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2023-02-20', 75000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 100000.00, 'Active');
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1001, 1, 'Database Setup', 'Initialize PostgreSQL clusters', 1, '2024-03-01');
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1002, 1, 'API Design', 'Define REST endpoints', 2, '2024-04-01');
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1003, 1, 'Frontend UI', 'Implement React components', 3, '2024-05-01');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 1001, 'Setting up primary node');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (2, 1001, 'Configuring replication');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) VALUES (1, 1, 101, 'Lead Dev', '2024-01-10');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) VALUES (2, 1, 102, 'UX Designer', '2024-01-15');

/* Additional fields for audit purposes */
ALTER TABLE employees ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

/* Final configuration cleanup */
UPDATE employees SET active = TRUE WHERE active IS NULL;
UPDATE tasks SET completed = FALSE WHERE completed IS NULL;
UPDATE departments SET contact_email = 'info@company.com' WHERE contact_email IS NULL;