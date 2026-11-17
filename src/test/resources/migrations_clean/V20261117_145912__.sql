DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE company_employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    status VARCHAR(50)
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES company_employees(employee_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description VARCHAR(500),
    hours_allocated INTEGER
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES company_employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER
);
CREATE TABLE system_audit_logs (
    event_id SERIAL PRIMARY KEY,
    actor_user VARCHAR(100),
    action_type VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100),
    old_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_employees TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_logs TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_audit_logs TO application_admin;
GRANT SELECT ON company_departments TO report_viewer;
GRANT SELECT ON company_employees TO report_viewer;
GRANT SELECT ON company_projects TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
GRANT SELECT ON employee_performance_logs TO report_viewer;
GRANT SELECT ON department_resources TO report_viewer;
INSERT INTO company_departments (dept_name, office_location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (dept_name, office_location, budget_limit) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO company_departments (dept_name, office_location, budget_limit) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO company_employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'Active');
INSERT INTO company_employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 'Active');
INSERT INTO company_employees (first_name, last_name, email, hire_date, department_id, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 2, 'Active');
INSERT INTO company_projects (project_title, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO company_projects (project_title, start_date, end_date, priority_level) VALUES ('Employee Portal', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Developer', 35);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 2, 'UI Designer', 10);
INSERT INTO employee_performance_logs (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance_logs (employee_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Very good technical skills');
INSERT INTO employee_performance_logs (employee_id, review_date, rating, comments) VALUES (3, '2023-12-01', 5, 'Exceptional support');
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Laptop', 20);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Monitor', 40);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (2, 'Office Desk', 10);
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'CREATE_DEPT', 'company_departments', NULL, 'Engineering');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'CREATE_EMP', 'company_employees', NULL, 'Alice Smith');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'CREATE_PROJ', 'company_projects', NULL, 'Cloud Migration');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'ASSIGN_EMP', 'project_assignments', NULL, 'Assigned 1 to 1');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'REVIEW', 'employee_performance_logs', NULL, 'Rating 5');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'RESOURCE_ADD', 'department_resources', NULL, 'Laptops 20');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SYSTEM_INIT', 'all', NULL, 'Migration Completed');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'GRANT_PERM', 'tables', NULL, 'application_admin');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'GRANT_PERM', 'tables', NULL, 'report_viewer');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VAL_CHECK', 'company_departments', 'Engineering', 'Validated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VAL_CHECK', 'company_employees', 'Alice Smith', 'Validated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VAL_CHECK', 'company_projects', 'Cloud Migration', 'Validated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VAL_CHECK', 'project_assignments', '1-1', 'Validated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VAL_CHECK', 'employee_performance_logs', '5', 'Validated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VAL_CHECK', 'department_resources', '20', 'Validated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'CLEANUP', 'temp_files', 'all', 'removed');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'OPTIMIZE', 'indexes', 'all', 'rebuilt');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'BACKUP', 'full_database', 'all', 'done');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SYNC', 'replication', 'none', 'active');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'REINDEX', 'company_employees', 'none', 'completed');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'VERIFY', 'data_integrity', 'none', 'passed');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'COMPRESS', 'logs', 'none', 'archived');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'MONITOR', 'cpu_usage', 'idle', 'checked');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'MONITOR', 'mem_usage', 'idle', 'checked');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'MONITOR', 'disk_io', 'idle', 'checked');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'MONITOR', 'network_io', 'idle', 'checked');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SECURITY', 'password_policy', 'standard', 'enforced');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SECURITY', 'ssl_status', 'enabled', 'verified');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'APP_CONFIG', 'max_connections', '100', 'set');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'APP_CONFIG', 'timeout', '30s', 'set');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'LOG_ROTATE', 'system_audit_logs', 'old', 'rotated');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SERVICE', 'auth_service', 'running', 'verified');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SERVICE', 'data_service', 'running', 'verified');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SERVICE', 'report_service', 'running', 'verified');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'SERVICE', 'queue_service', 'running', 'verified');
INSERT INTO system_audit_logs (actor_user, action_type, table_affected, old_value, new_value) VALUES ('admin', 'FINAL_REPORT', 'system_state', 'ready', 'finalized')