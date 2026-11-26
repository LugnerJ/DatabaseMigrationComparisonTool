DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    executed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 75000, 'Developer');
INSERT INTO projects (title, description, start_date, status, manager_id) VALUES ('Migration Alpha', 'Migrating legacy system', '2023-01-01', 'in-progress', 1);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (1, 'Setup DB', 1, '2023-02-01', 20);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (1, 'API Design', 2, '2023-02-15', 40);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, estimated_hours) VALUES (1, 'UI Components', 3, '2023-03-01', 60);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'departments', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'projects', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'employees', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'employees', 2, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_tasks', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_tasks', 2, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_tasks', 3, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_members', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('INSERT', 'project_members', 2, 'system');
UPDATE departments SET budget = budget + 50000 WHERE code = 'ENG';
UPDATE projects SET status = 'active' WHERE title = 'Migration Alpha';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Dev';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Setup DB';
UPDATE project_tasks SET estimated_hours = 45 WHERE task_name = 'API Design';
UPDATE project_members SET role = 'Senior Developer' WHERE employee_id = 2;
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('UPDATE', 'projects', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('UPDATE', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('UPDATE', 'project_tasks', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('UPDATE', 'project_tasks', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, executed_by) VALUES ('UPDATE', 'project_members', 2, 'admin');