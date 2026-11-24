DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS internal_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code CHAR(5),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INT,
    status VARCHAR(20)
);

CREATE TABLE internal_projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    deadline DATE,
    priority_level INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES internal_projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    hours_allocated INT,
    role_description TEXT
);

CREATE TABLE employee_performance (
    review_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    comments TEXT
);

CREATE TABLE department_resources (
    resource_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INT,
    last_maintained DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    description TEXT,
    severity_level INT
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON internal_projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON internal_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
GRANT SELECT ON system_logs TO manager_user;

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'NYC01', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'HR', 'NYC02', 100000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2022-01-15', 85000, 'ACTIVE');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2022-02-20', 92000, 'ACTIVE');
INSERT INTO internal_projects (project_id, project_name, start_date, deadline, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, hours_allocated, role_description) VALUES (1, 5001, 101, 40, 'Lead Architect');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-06-01', 5, 'Excellent performance');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, last_maintained) VALUES (9001, 1, 'Server Rack', 10, '2023-05-10');
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('LOGIN', 'User manager_user logged in', 1);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DB_INIT', 'Tables created successfully', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('PERM', 'Grants assigned', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DATA', 'Initial records inserted', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('MAINT', 'Migration completed', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 1', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 2', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 3', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 4', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 5', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 6', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 7', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 8', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 9', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 10', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 11', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 12', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 13', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 14', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 15', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 16', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 17', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 18', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 19', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 20', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 21', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 22', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 23', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 24', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 25', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 26', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 27', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 28', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 29', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 30', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 31', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 32', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 33', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 34', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 35', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 36', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 37', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 38', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 39', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 40', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 41', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 42', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 43', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 44', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 45', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 46', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 47', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 48', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 49', 0);
INSERT INTO system_logs (event_type, description, severity_level) VALUES ('DEBUG', 'Verification step 50', 0)