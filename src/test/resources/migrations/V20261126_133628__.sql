DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS job_roles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    country_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES company_locations(location_id),
    budget NUMERIC(15, 2)
);
CREATE TABLE job_roles (
    role_id INTEGER PRIMARY KEY,
    role_title VARCHAR(255) NOT NULL,
    base_salary_min INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES job_roles(role_id),
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status_code INTEGER
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_date DATE,
    description VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    execution_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(1000)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON company_locations TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON company_locations TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_milestones TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON audit_logs TO data_analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_PROJECT_DURATION_YEARS', '10');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAINTENANCE_WINDOW', '02:00-04:00');
INSERT INTO system_configurations (config_key, config_value) VALUES ('DEFAULT_LOCALE', 'en-US');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_EMPLOYEE_COUNT', '5000');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENABLE_LOGGING', 'TRUE');
INSERT INTO system_configurations (config_key, config_value) VALUES ('NOTIFICATION_EMAIL', 'admin@corp.local');
INSERT INTO system_configurations (config_key, config_value) VALUES ('SESSION_TIMEOUT', '3600');
INSERT INTO system_configurations (config_key, config_value) VALUES ('API_VERSION', '2.4.1');
INSERT INTO system_configurations (config_key, config_value) VALUES ('RETENTION_DAYS', '90');
INSERT INTO system_configurations (config_key, config_value) VALUES ('THEME_COLOR', 'BLUE');
INSERT INTO company_locations (location_id, location_name, country_code, is_active) VALUES (1, 'New York HQ', 'US', TRUE);
INSERT INTO company_locations (location_id, location_name, country_code, is_active) VALUES (2, 'London Branch', 'UK', TRUE);
INSERT INTO company_locations (location_id, location_name, country_code, is_active) VALUES (3, 'Tokyo Office', 'JP', TRUE);
INSERT INTO departments (department_id, department_name, location_id, budget) VALUES (10, 'Engineering', 1, 5000000.00);
INSERT INTO departments (department_id, department_name, location_id, budget) VALUES (20, 'Human Resources', 2, 1000000.00);
INSERT INTO departments (department_id, department_name, location_id, budget) VALUES (30, 'Marketing', 3, 2500000.00);
INSERT INTO job_roles (role_id, role_title, base_salary_min) VALUES (1, 'Software Engineer', 80000);
INSERT INTO job_roles (role_id, role_title, base_salary_min) VALUES (2, 'HR Specialist', 60000);
INSERT INTO job_roles (role_id, role_title, base_salary_min) VALUES (3, 'Marketing Manager', 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, role_id, hire_date) VALUES (101, 'John', 'Doe', 'jdoe@corp.local', 10, 1, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, role_id, hire_date) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.local', 20, 2, '2021-03-22');
INSERT INTO projects (project_id, project_name, department_id, start_date, estimated_end_date, priority_level) VALUES (500, 'Cloud Migration', 10, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, department_id, start_date, estimated_end_date, priority_level) VALUES (501, 'Employee Retention', 20, '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code) VALUES (9001, 500, 'Setup Kubernetes', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code) VALUES (9002, 501, 'Survey Distribution', 102, 1);
INSERT INTO project_milestones (milestone_id, project_id, milestone_date, description) VALUES (1, 500, '2023-06-30', 'Infrastructure Ready');
INSERT INTO project_milestones (milestone_id, project_id, milestone_date, description) VALUES (2, 501, '2023-07-15', 'Survey Phase Complete');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, hours_allocated) VALUES (1, 101, 500, 160);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, hours_allocated) VALUES (2, 102, 501, 80);
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('INIT', 'admin', 'Schema migration complete');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('USER_CREATION', 'admin', 'Created project_manager_user');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('USER_CREATION', 'admin', 'Created data_analyst_user');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('GRANT', 'admin', 'Granted permissions to project_manager_user');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('GRANT', 'admin', 'Granted permissions to data_analyst_user');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('TABLE_MOD', 'admin', 'Added phone_number to employees');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('TABLE_MOD', 'admin', 'Added manager_id to employees');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('TABLE_MOD', 'admin', 'Added client_name to projects');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('TABLE_MOD', 'admin', 'Added risk_factor to projects');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('TABLE_MOD', 'admin', 'Added due_date to project_tasks');
INSERT INTO audit_logs (action_type, performed_by, details) VALUES ('TABLE_MOD', 'admin', 'Added complexity_score to project_tasks');