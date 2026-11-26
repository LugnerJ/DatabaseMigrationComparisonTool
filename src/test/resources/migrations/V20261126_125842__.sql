DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON audit_logs TO auditor;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON tasks TO auditor;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO employees (dept_id, full_name, email, hire_date, salary) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-10', 85000);
INSERT INTO employees (dept_id, full_name, email, hire_date, salary) VALUES (1, 'Bob Johnson', 'bob@company.com', '2021-03-15', 78000);
INSERT INTO projects (project_code, project_name, start_date, priority) VALUES ('PRJ-001', 'Database Migration', '2023-01-01', 1);
INSERT INTO projects (project_code, project_name, start_date, priority) VALUES ('PRJ-002', 'Cloud Transition', '2023-06-01', 2);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Analyze Schema', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Create Migrations', 'Pending');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial analysis completed');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Admin');
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE tasks SET status = 'Completed' WHERE id = 1;
UPDATE projects SET end_date = '2024-12-31' WHERE project_code = 'PRJ-001';
UPDATE audit_logs SET performed_by = 'system_user' WHERE action_type = 'INSERT';
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for requirements');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'tasks', 1, 'manager');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'task_comments', 2, 'user');
UPDATE departments SET manager_name = 'Sarah Connor' WHERE dept_name = 'Engineering';
UPDATE departments SET manager_name = 'Kyle Reese' WHERE dept_name = 'Marketing';
INSERT INTO employees (dept_id, full_name, email, hire_date, salary, phone_number) VALUES (2, 'John Doe', 'john@company.com', '2022-05-20', 60000, '555-0101');
ALTER TABLE projects ADD COLUMN total_budget INTEGER;
UPDATE projects SET total_budget = 150000 WHERE project_code = 'PRJ-001';
UPDATE projects SET total_budget = 250000 WHERE project_code = 'PRJ-002';
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20) DEFAULT 'Full-Time';
UPDATE employees SET employment_status = 'Full-Time' WHERE id > 0;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE tasks SET created_at = CURRENT_TIMESTAMP WHERE id > 0;
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'employees', 1, 'hr_dept');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 3, 'hr_dept');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'projects', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'tasks', 1, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'departments', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'employees', 2, 'hr_dept');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'employees', 1, 'hr_dept');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'tasks', 2, 'manager');