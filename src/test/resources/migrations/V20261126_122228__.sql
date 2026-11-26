DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE
);

CREATE TABLE projects (
    id INT PRIMARY KEY,
    manager_id INT REFERENCES employees(id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_tasks (
    id INT PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    description TEXT,
    status VARCHAR(50),
    assigned_to INT REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description VARCHAR(200),
    hours_allocated INT,
    PRIMARY KEY (employee_id, project_id)
);

INSERT INTO departments (id, name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (id, name, budget, location) VALUES (2, 'Marketing', 250000, 'San Francisco');
INSERT INTO departments (id, name, budget, location) VALUES (3, 'HR', 100000, 'Chicago');

INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 1, 'John', 'Doe', 'john@example.com', 80000, '2020-01-01');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 1, 'Jane', 'Smith', 'jane@example.com', 85000, '2019-05-15');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 2, 'Alice', 'Johnson', 'alice@example.com', 75000, '2021-03-10');

INSERT INTO projects (id, manager_id, title, start_date, end_date, priority) VALUES (1, 1, 'System Upgrade', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (id, manager_id, title, start_date, end_date, priority) VALUES (2, 2, 'New Web Portal', '2023-06-01', '2024-06-01', 2);

INSERT INTO project_tasks (id, project_id, description, status, assigned_to) VALUES (1, 1, 'Setup Database', 'Completed', 1);
INSERT INTO project_tasks (id, project_id, description, status, assigned_to) VALUES (2, 1, 'Update Servers', 'In Progress', 2);
INSERT INTO project_tasks (id, project_id, description, status, assigned_to) VALUES (3, 2, 'Design Mockups', 'Pending', 3);

INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Backend Dev', 35);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 2, 'UI Designer', 30);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_user TO manager_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';

INSERT INTO departments (id, name, budget, location, internal_code) VALUES (4, 'Sales', 300000, 'London', 'SLS01');
INSERT INTO departments (id, name, budget, location, internal_code) VALUES (5, 'Operations', 400000, 'Berlin', 'OPS01');
INSERT INTO departments (id, name, budget, location, internal_code) VALUES (6, 'R&D', 900000, 'Tokyo', 'RD001');

UPDATE employees SET middle_name = 'Middle', is_active = TRUE WHERE id = 1;
UPDATE employees SET middle_name = 'Marie', is_active = TRUE WHERE id = 2;
UPDATE employees SET middle_name = 'Jane', is_active = TRUE WHERE id = 3;

UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE projects SET progress_percentage = 50 WHERE id = 2;

UPDATE project_tasks SET estimated_hours = 100, actual_hours = 100 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 200, actual_hours = 50 WHERE id = 2;

CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action) VALUES ('Migration Completed');
INSERT INTO audit_logs (action) VALUES ('Roles configured');
INSERT INTO audit_logs (action) VALUES ('Initial data populated');
INSERT INTO audit_logs (action) VALUES ('Constraints verified');
INSERT INTO audit_logs (action) VALUES ('Indexes validated');
INSERT INTO audit_logs (action) VALUES ('Permissions applied');
INSERT INTO audit_logs (action) VALUES ('Schema extensions completed');
INSERT INTO audit_logs (action) VALUES ('System ready');
INSERT INTO audit_logs (action) VALUES ('Maintenance mode disabled');
INSERT INTO audit_logs (action) VALUES ('Backup created');
INSERT INTO audit_logs (action) VALUES ('Sync with remote started');
INSERT INTO audit_logs (action) VALUES ('Sync with remote finished');
INSERT INTO audit_logs (action) VALUES ('Email notifications enabled');
INSERT INTO audit_logs (action) VALUES ('Caching strategy updated');
INSERT INTO audit_logs (action) VALUES ('Load balancer adjusted');
INSERT INTO audit_logs (action) VALUES ('Session timeout defined');
INSERT INTO audit_logs (action) VALUES ('Security headers configured');
INSERT INTO audit_logs (action) VALUES ('Cleanup task scheduled');
INSERT INTO audit_logs (action) VALUES ('Log rotation active');
INSERT INTO audit_logs (action) VALUES ('External APIs registered');
INSERT INTO audit_logs (action) VALUES ('Webhook endpoints active');
INSERT INTO audit_logs (action) VALUES ('Message queues initialized');
INSERT INTO audit_logs (action) VALUES ('Read replicas synced');
INSERT INTO audit_logs (action) VALUES ('Reporting engine started');
INSERT INTO audit_logs (action) VALUES ('Data validation enabled');
INSERT INTO audit_logs (action) VALUES ('Health checks running');
INSERT INTO audit_logs (action) VALUES ('Service mesh updated');
INSERT INTO audit_logs (action) VALUES ('Auto-scaling policies defined');
INSERT INTO audit_logs (action) VALUES ('Metric collection active');
INSERT INTO audit_logs (action) VALUES ('Monitoring dashboard ready');