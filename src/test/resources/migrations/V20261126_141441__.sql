DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    due_date TIMESTAMP,
    difficulty_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    user_performed VARCHAR(100),
    operation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    UNIQUE(employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2021-03-10', 75000, 2);

INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Mobile App', '2023-06-01', '2024-06-01', 2, 'Planning');

INSERT INTO tasks (project_id, assigned_to, description, due_date, difficulty_score, complexity_level) VALUES (1, 1, 'Setup infrastructure', '2023-02-01', 8, 'High');
INSERT INTO tasks (project_id, assigned_to, description, due_date, difficulty_score, complexity_level) VALUES (1, 2, 'Database migration', '2023-03-01', 7, 'Medium');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Infrastructure ready');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Great job');

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (2, 1, 'Developer', 40);

INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('CREATE', 'employees', 1, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('CREATE', 'employees', 2, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('CREATE', 'projects', 1, 'system');

INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('UPDATE', 'tasks', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('UPDATE', 'tasks', 2, 'admin');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;

INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building F', 120000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', '2022-02-20', 65000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-10', 70000, 4);

INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('INSERT', 'departments', 4, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, user_performed) VALUES ('INSERT', 'departments', 5, 'system');

UPDATE projects SET priority = 3 WHERE project_id = 2;
UPDATE tasks SET difficulty_score = 5 WHERE task_id = 2;