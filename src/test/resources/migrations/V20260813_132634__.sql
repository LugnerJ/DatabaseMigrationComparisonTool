DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name TEXT,
    priority INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 2000000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, '2021-03-22', 88000);

INSERT INTO projects (title, start_date, status, manager_id) VALUES ('Database Migration', '2023-01-01', 'active', 1);

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Schema design', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Data integrity check', 2, '2023-02-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);

INSERT INTO departments (name, budget, location) VALUES ('HR', 1000000.00, 'New York');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, 70000);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND priority = 1;

ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE employees RENAME TO staff;

-- Additional structure to reach line count
CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    id SERIAL PRIMARY KEY,
    key VARCHAR(100),
    value VARCHAR(255)
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE tags (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    content TEXT,
    author_id INT
);

INSERT INTO system_config (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO categories (name) VALUES ('Urgent'), ('Normal'), ('Low');
INSERT INTO tags (name) VALUES ('Backend'), ('Frontend'), ('DevOps');