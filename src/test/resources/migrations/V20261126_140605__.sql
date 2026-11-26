DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS task_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_message TEXT,
    performed_by VARCHAR(100),
    duration_minutes INTEGER,
    recorded_at TIMESTAMP WITH TIME ZONE
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON task_logs TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO projects (title, description, department_id, status, priority) VALUES ('Migration V1', 'Database refactor', 1, 'In Progress', 1);
INSERT INTO projects (title, description, department_id, status, priority) VALUES ('Hiring Drive', 'Recruitment', 2, 'Pending', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-20', 92000, 1);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Systems Architect');
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Initial setup', 'admin', 60, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Schema design', 'admin', 120, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'User creation', 'admin', 30, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Index optimization', 'admin', 45, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Integration testing', 'admin', 200, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Bug fixing', 'admin', 90, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Documentation', 'admin', 50, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Code review', 'admin', 60, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Final deployment', 'admin', 15, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (1, 'Post-deployment cleanup', 'admin', 25, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Drafting advertisement', 'admin', 180, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Social media posting', 'admin', 40, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Scheduling interviews', 'admin', 100, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Candidate screening', 'admin', 300, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Interview phase 1', 'admin', 240, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Interview phase 2', 'admin', 240, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Offer letter drafting', 'admin', 60, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Offer delivery', 'admin', 30, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Onboarding preparation', 'admin', 120, CURRENT_TIMESTAMP);
INSERT INTO task_logs (project_id, log_message, performed_by, duration_minutes, recorded_at) VALUES (2, 'Welcome kit setup', 'admin', 45, CURRENT_TIMESTAMP);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN estimated_completion_date DATE;
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
UPDATE departments SET internal_code = 'ENG-01', head_of_department = 'Alice' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01', head_of_department = 'Bob' WHERE name = 'HR';
UPDATE departments SET internal_code = 'SLS-01', head_of_department = 'Charlie' WHERE name = 'Sales';
UPDATE projects SET progress_percentage = 50, estimated_hours = 400 WHERE title = 'Migration V1';
UPDATE projects SET progress_percentage = 10, estimated_hours = 200 WHERE title = 'Hiring Drive';
UPDATE employees SET phone_number = '555-0101', emergency_contact = 'Jane Doe' WHERE email = 'john.doe@company.com';
UPDATE employees SET phone_number = '555-0102', emergency_contact = 'John Smith' WHERE email = 'jane.smith@company.com';
UPDATE project_assignments SET is_primary = TRUE WHERE role_description = 'Lead Developer';
UPDATE task_logs SET severity_level = 'Low' WHERE duration_minutes < 60;
UPDATE task_logs SET severity_level = 'Medium' WHERE duration_minutes >= 60 AND duration_minutes < 150;
UPDATE task_logs SET severity_level = 'High' WHERE duration_minutes >= 150;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO employee_role;
GRANT SELECT, INSERT, UPDATE ON projects TO employee_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT, INSERT ON task_logs TO employee_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO PUBLIC;
GRANT SELECT ON departments TO PUBLIC;