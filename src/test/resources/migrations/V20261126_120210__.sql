DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 'Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 92000, 'Lead');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status) VALUES (500, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completed) VALUES (1000, 500, 'Infrastructure Setup', '2023-06-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completed) VALUES (1001, 500, 'Data Migration', '2023-09-01', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5000, 500, 101, 'Backend dev');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5001, 500, 102, 'System Architect');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN;

INSERT INTO departments (dept_id, dept_name, dept_location, budget, internal_code, region) VALUES (3, 'Research', 'Lab 1', 750000, 'RES-01', 'North');
INSERT INTO departments (dept_id, dept_name, dept_location, budget, internal_code, region) VALUES (4, 'Sales', 'Tower C', 300000, 'SAL-01', 'South');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, phone_number, address) VALUES (201, 3, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-20', 70000, 'Researcher', '555-0101', '123 Pine St');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, phone_number, address) VALUES (202, 4, 'Dana', 'White', 'dana@company.com', '2019-08-11', 65000, 'Sales Rep', '555-0102', '456 Oak St');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (600, 3, 'AI Prototype', '2023-05-01', '2024-05-01', 'active', 1, 201);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (601, 4, 'Market Expansion', '2023-06-01', '2023-12-01', 'active', 2, 202);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completed, estimated_hours, dependency_id) VALUES (2000, 600, 'Model Training', '2023-10-01', FALSE, 150, NULL);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, completed, estimated_hours, dependency_id) VALUES (2001, 601, 'Regional Research', '2023-08-01', FALSE, 80, NULL);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, efficiency_rating, bonus_eligible) VALUES (6000, 600, 201, 'Chief Researcher', 9, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, efficiency_rating, bonus_eligible) VALUES (6001, 601, 202, 'Lead Sales', 8, TRUE);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

CREATE TABLE system_settings (
    key VARCHAR(50) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_settings (key, value) VALUES ('env', 'production');
INSERT INTO system_settings (key, value) VALUES ('version', '1.6.0');
INSERT INTO system_settings (key, value) VALUES ('max_connections', '100');
INSERT INTO system_settings (key, value) VALUES ('timeout', '30');
INSERT INTO system_settings (key, value) VALUES ('maintenance', 'false');

ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN old_value TEXT;
ALTER TABLE audit_log ADD COLUMN new_value TEXT;
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE system_settings ADD COLUMN created_by VARCHAR(50);

INSERT INTO audit_log (table_name, action_type, user_name, ip_address) VALUES ('employees', 'INSERT', 'admin', '127.0.0.1');
INSERT INTO audit_log (table_name, action_type, user_name, ip_address) VALUES ('projects', 'UPDATE', 'manager', '192.168.1.1');
INSERT INTO system_settings (key, value, description, created_by) VALUES ('theme', 'dark', 'User Interface Theme', 'system');
INSERT INTO system_settings (key, value, description, created_by) VALUES ('retention_days', '30', 'Log retention period', 'admin');

GRANT SELECT ON audit_log TO analyst_user;
GRANT SELECT, INSERT ON system_settings TO manager_role;

-- End of migration script sequence