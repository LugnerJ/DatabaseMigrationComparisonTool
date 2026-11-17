DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_directory;
DROP TABLE IF EXISTS access_logs;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS data_manager;
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_directory (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255)
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER,
    contact_number VARCHAR(20),
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL,
    project_code VARCHAR(20),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    allocation_percentage INTEGER
);
CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    accessed_at TIMESTAMP WITH TIME ZONE,
    operation_type VARCHAR(20),
    target_table VARCHAR(50)
);
INSERT INTO department_directory (dept_name, floor_number, budget_allocation, manager_email) VALUES ('Engineering', 1, 500000.00, 'eng@company.com');
INSERT INTO department_directory (dept_name, floor_number, budget_allocation, manager_email) VALUES ('Human Resources', 2, 150000.00, 'hr@company.com');
INSERT INTO department_directory (dept_name, floor_number, budget_allocation, manager_email) VALUES ('Marketing', 3, 300000.00, 'mkt@company.com');
INSERT INTO employee_records (first_name, last_name, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', '2020-01-15', 85000, 1, 'Senior Dev');
INSERT INTO employee_records (first_name, last_name, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Jones', '2021-03-22', 65000, 1, 'Junior Dev');
INSERT INTO employee_records (first_name, last_name, hire_date, salary, dept_id, job_title) VALUES ('Charlie', 'Brown', '2019-11-05', 70000, 2, 'HR Specialist');
INSERT INTO project_assignments (emp_id, project_code, start_date, status, allocation_percentage) VALUES (1, 'P001', '2023-01-01', 'Active', 100);
INSERT INTO project_assignments (emp_id, project_code, start_date, status, allocation_percentage) VALUES (2, 'P002', '2023-02-01', 'Active', 50);
INSERT INTO project_assignments (emp_id, project_code, start_date, status, allocation_percentage) VALUES (3, 'P003', '2023-03-01', 'Pending', 100);
GRANT SELECT, INSERT, UPDATE ON department_directory TO data_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_manager;
GRANT SELECT ON access_logs TO audit_user;
ALTER TABLE department_directory ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE access_logs ADD COLUMN ip_address VARCHAR(45);
UPDATE department_directory SET region_code = 'US-EAST' WHERE dept_id = 1;
UPDATE department_directory SET region_code = 'US-WEST' WHERE dept_id = 2;
UPDATE employee_records SET emergency_contact = 'Unknown' WHERE emp_id = 1;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 1;
INSERT INTO access_logs (username, accessed_at, operation_type, target_table, ip_address) VALUES ('admin', CURRENT_TIMESTAMP, 'INSERT', 'department_directory', '192.168.1.1');
INSERT INTO access_logs (username, accessed_at, operation_type, target_table, ip_address) VALUES ('data_manager', CURRENT_TIMESTAMP, 'UPDATE', 'employee_records', '192.168.1.5');
INSERT INTO access_logs (username, accessed_at, operation_type, target_table, ip_address) VALUES ('audit_user', CURRENT_TIMESTAMP, 'SELECT', 'all', '192.168.1.10');
COMMIT;