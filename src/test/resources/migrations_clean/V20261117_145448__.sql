DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'OPEN'
);
CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES employees(employee_id),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_dependencies (
    dependency_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    depends_on_task_id INTEGER REFERENCES tasks(task_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_dependencies TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;
GRANT SELECT ON TABLE departments TO developer;
GRANT SELECT ON TABLE employees TO developer;
GRANT SELECT ON TABLE projects TO developer;
GRANT SELECT, UPDATE ON TABLE tasks TO developer;
GRANT SELECT, INSERT ON TABLE task_history TO developer;
GRANT SELECT, INSERT ON TABLE task_comments TO developer;
GRANT SELECT ON TABLE task_dependencies TO developer;
GRANT SELECT ON TABLE project_assignments TO developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-05-15', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 'ACTIVE', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, priority, due_date, status, estimated_hours) VALUES (1, 1, 2, 'Setup DB', 'Initialize Postgres', 1, '2023-02-01 09:00:00+00', 'IN_PROGRESS', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, priority, due_date, status, estimated_hours) VALUES (2, 1, 1, 'Review Schema', 'Audit tables', 2, '2023-02-15 17:00:00+00', 'OPEN', 20);
INSERT INTO task_history (history_id, task_id, changed_by, old_status, new_status) VALUES (1, 1, 1, 'OPEN', 'IN_PROGRESS');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 2, 'Started initial setup.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 1, 2, 'Contributor');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE tasks SET status = 'COMPLETED' WHERE due_date < '2023-01-01';
DELETE FROM task_comments WHERE content = 'test';
DELETE FROM task_history WHERE history_id = 999;
CREATE TABLE audit_log (log_id INTEGER PRIMARY KEY, log_message TEXT);
DROP TABLE audit_log;