DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_code VARCHAR(20),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, office_code, budget) VALUES ('Engineering', 'ENG01', 500000.00);
INSERT INTO departments (name, office_code, budget) VALUES ('Marketing', 'MKT01', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO projects (title, description, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 1);
INSERT INTO project_tasks (project_id, task_name, deadline) VALUES (1, 'Define architecture', '2024-12-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, deadline) VALUES (1, 'Setup CI/CD', '2024-12-15 17:00:00');
INSERT INTO project_tasks (project_id, task_name, deadline) VALUES (1, 'Database backup', '2024-12-20 17:00:00');
INSERT INTO project_tasks (project_id, task_name, deadline) VALUES (1, 'Firewall config', '2024-12-22 17:00:00');
INSERT INTO project_tasks (project_id, task_name, deadline) VALUES (1, 'Load balancer', '2024-12-25 17:00:00');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(10) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
UPDATE projects SET progress_percentage = 10 WHERE project_id = 1;
UPDATE employees SET status = 'active' WHERE status IS NULL;
UPDATE departments SET internal_code = 'D01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'D02' WHERE name = 'Marketing';
UPDATE projects SET visibility_level = 'public' WHERE priority > 5;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Define architecture';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Setup CI/CD';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Database backup';
UPDATE project_tasks SET estimated_hours = 30 WHERE task_name = 'Firewall config';
UPDATE project_tasks SET estimated_hours = 50 WHERE task_name = 'Load balancer';
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'CREATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'CREATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('departments', 'CREATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_tasks', 'CREATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_members', 'CREATE', 'admin');
COMMIT;