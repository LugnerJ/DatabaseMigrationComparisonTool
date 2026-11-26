DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS security_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS manager_user;
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES company_employees(emp_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE TABLE employee_performance (
    report_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES company_employees(emp_id),
    rating INTEGER,
    review_date DATE,
    comments TEXT
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    status VARCHAR(50)
);
CREATE TABLE security_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP,
    user_invoked VARCHAR(50),
    details TEXT
);
CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255)
);
INSERT INTO company_departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO company_departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO company_departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO company_employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000.00);
INSERT INTO company_employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 60000.00);
INSERT INTO company_employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, 95000.00);
INSERT INTO company_projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO company_projects (project_name, start_date, status) VALUES ('AI Integration', '2023-06-01', 'In Progress');
INSERT INTO project_assignments (emp_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead Developer', 40);
INSERT INTO project_assignments (emp_id, project_id, role, hours_allocated) VALUES (3, 2, 'Data Scientist', 35);
INSERT INTO employee_performance (emp_id, rating, review_date) VALUES (1, 5, '2023-12-01');
INSERT INTO employee_performance (emp_id, rating, review_date) VALUES (3, 4, '2023-12-01');
INSERT INTO department_resources (dept_id, resource_name, quantity, status) VALUES (1, 'Server Rack', 10, 'Active');
INSERT INTO department_resources (dept_id, resource_name, quantity, status) VALUES (1, 'Laptop', 50, 'Available');
INSERT INTO security_logs (event_type, event_timestamp, user_invoked, details) VALUES ('LOGIN', CURRENT_TIMESTAMP, 'admin', 'System login successful');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('MAX_LOGIN_ATTEMPTS', '5');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('MAINTENANCE_MODE', 'FALSE');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_user;
GRANT SELECT, INSERT, UPDATE ON company_employees, project_assignments, employee_performance TO manager_user;
ALTER TABLE company_employees ADD COLUMN department_head BOOLEAN DEFAULT FALSE;
ALTER TABLE company_projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE department_resources ADD COLUMN last_serviced DATE;
ALTER TABLE security_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_settings ADD COLUMN description TEXT;
UPDATE company_employees SET department_head = TRUE WHERE emp_id = 1;
UPDATE company_projects SET priority_level = 2 WHERE project_id = 1;
UPDATE department_resources SET last_serviced = CURRENT_DATE WHERE resource_id = 1;
UPDATE security_logs SET ip_address = '192.168.1.1' WHERE log_id = 1;
UPDATE system_settings SET description = 'Max allowed failed attempts' WHERE setting_key = 'MAX_LOGIN_ATTEMPTS';
COMMIT;