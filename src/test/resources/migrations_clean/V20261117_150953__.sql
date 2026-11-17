DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    complexity_level INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    hours_spent INTEGER,
    logged_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'San Francisco', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 85000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 70000, 'Active');

INSERT INTO projects (title, description, start_date, end_date, manager_id, priority, is_active) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-06-01', '2024-06-01', 1, 1, TRUE);
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority, is_active) VALUES ('Security Audit', 'Review system access protocols', '2023-09-01', '2023-12-01', 1, 2, TRUE);

INSERT INTO tasks (project_id, assigned_to, task_name, complexity_level, estimated_hours, deadline) VALUES (1, 2, 'Setup VPC', 3, 20, '2023-10-15 17:00:00');
INSERT INTO tasks (project_id, assigned_to, task_name, complexity_level, estimated_hours, deadline) VALUES (1, 2, 'Configure IAM', 2, 10, '2023-10-20 17:00:00');
INSERT INTO tasks (project_id, assigned_to, task_name, complexity_level, estimated_hours, deadline) VALUES (2, 2, 'Log Analysis', 4, 40, '2023-11-01 17:00:00');

INSERT INTO task_logs (task_id, log_entry, hours_spent, logged_by) VALUES (1, 'Completed initial VPC setup', 5, 2);
INSERT INTO task_logs (task_id, log_entry, hours_spent, logged_by) VALUES (1, 'Add subnets', 3, 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Cloud Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_logs ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN peer_reviewer_id INTEGER;

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET is_active = FALSE WHERE id = 2;
UPDATE tasks SET complexity_level = 5 WHERE complexity_level < 3;
UPDATE departments SET budget = budget * 1.05 WHERE location = 'New York';

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM tasks WHERE deadline < CURRENT_TIMESTAMP;
SELECT * FROM projects p JOIN departments d ON d.id = p.id;

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE task_logs;
VACUUM ANALYZE project_assignments;