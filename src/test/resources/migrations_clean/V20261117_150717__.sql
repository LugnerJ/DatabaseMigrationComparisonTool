DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS system_auditor;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INTEGER
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    office_location VARCHAR(200)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority VARCHAR(20) DEFAULT 'medium',
    due_date DATE
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO system_auditor;
INSERT INTO departments (dept_name, budget, office_location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (dept_name, budget, office_location) VALUES ('Marketing', 1200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'Project Manager');
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'active');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Database Refactor', 'Rewrite schema to support modularity');
INSERT INTO task_logs (task_id, log_message, severity_level) VALUES (1, 'Initial migration step completed', 'info');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Project Lead');
UPDATE employees SET salary = 95000.00 WHERE email = 'alice@company.com';
UPDATE projects SET end_date = '2024-12-31' WHERE project_name = 'Cloud Migration';
UPDATE departments SET head_count_target = 50 WHERE dept_name = 'Engineering';