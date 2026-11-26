DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    rank_level INTEGER DEFAULT 1,
    office_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 3,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(50)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_performed VARCHAR(50),
    timestamp_log TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT, INSERT ON projects TO application_user_01;
GRANT SELECT ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_02;
INSERT INTO departments (dept_name, budget_limit, location_city) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget_limit, location_city) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (dept_name, budget_limit, location_city) VALUES ('Marketing', 300000.00, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, salary, office_code) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00, 'NYC01');
INSERT INTO employees (first_name, last_name, email, salary, office_code) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 92000.00, 'CHI01');
INSERT INTO employees (first_name, last_name, email, salary, office_code) VALUES ('Robert', 'Brown', 'robert.b@example.com', 75000.00, 'SFO01');
INSERT INTO projects (project_name, start_date, dept_id, status, priority_score) VALUES ('Cloud Migration', '2024-01-01', 1, 'active', 10);
INSERT INTO projects (project_name, start_date, dept_id, status, priority_score) VALUES ('HR Portal', '2024-02-01', 2, 'planned', 5);
INSERT INTO projects (project_name, start_date, dept_id, status, priority_score) VALUES ('Brand Awareness', '2024-03-01', 3, 'active', 8);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup cloud environment', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Data migration testing', 2, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Define requirements', 3, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Campaign strategy', 2, 3);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 2, 'HR Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 3, 'Marketing Manager');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('LOGIN', 'admin', 'System initialized');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('TABLE_CREATION', 'admin', 'Created base tables');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('USER_GRANT', 'admin', 'Granted permissions to application_user_01');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('DATA_SEED', 'admin', 'Seeded initial records');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('SCHEMA_UPDATE', 'admin', 'Added extra columns to employees and projects');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('INFO', 'admin', 'Migration sequence completed');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('INFO', 'system', 'Postgres version check passed');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('INFO', 'system', 'Tables validated successfully');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('MAINTENANCE', 'admin', 'Cleanup of temporary data');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('CONFIG', 'admin', 'Memory settings adjusted');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('SEC_AUDIT', 'security_officer', 'Audit of application_user_01 initiated');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('SEC_AUDIT', 'security_officer', 'Audit complete');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('HEALTH_CHECK', 'system', 'All services stable');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('INFO', 'admin', 'Final sync complete');
INSERT INTO audit_logs (event_type, user_performed, details) VALUES ('INFO', 'admin', 'Database ready for production');