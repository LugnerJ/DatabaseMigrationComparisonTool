DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocated_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000, '2020-01-15', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 92000, '2019-05-20', 'Lead Architect');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (2, 'Alice', 'Johnson', 'alice.j@company.com', 70000, '2021-03-10', 'Marketing Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (3, 'Bob', 'Brown', 'bob.b@company.com', 65000, '2022-07-01', 'HR Coordinator');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (4, 'Charlie', 'Davis', 'charlie.d@company.com', 75000, '2020-11-12', 'Account Executive');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocated_hours, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1000, 'IN_PROGRESS');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocated_hours, status) VALUES (2, 'AI Integration', '2023-02-01', '2024-02-01', 1500, 'IN_PROGRESS');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocated_hours, status) VALUES (3, 'Summer Campaign', '2023-05-01', '2023-08-01', 400, 'COMPLETED');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, allocated_hours, status) VALUES (5, 'Q4 Expansion', '2023-10-01', '2024-01-01', 600, 'PLANNED');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 2, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 3, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 4, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 5, 'admin_user');
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE project_assignments SET priority_level = 1 WHERE id = 1;
UPDATE project_assignments SET priority_level = 2 WHERE id = 2;
UPDATE project_assignments SET priority_level = 3 WHERE id = 3;
UPDATE project_assignments SET priority_level = 1 WHERE id = 4;
UPDATE departments SET internal_code = 'ENG01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE id = 3;
UPDATE departments SET internal_code = 'SLS01' WHERE id = 4;
UPDATE audit_logs SET severity_level = 'LOW' WHERE id = 1;
UPDATE audit_logs SET severity_level = 'LOW' WHERE id = 2;
UPDATE audit_logs SET severity_level = 'MEDIUM' WHERE id = 3;
UPDATE audit_logs SET severity_level = 'HIGH' WHERE id = 4;
UPDATE audit_logs SET severity_level = 'HIGH' WHERE id = 5;
CREATE TABLE vendor_contacts (id SERIAL PRIMARY KEY, name VARCHAR(255), service_type VARCHAR(100));
CREATE TABLE support_tickets (id SERIAL PRIMARY KEY, employee_id INTEGER, description TEXT, status VARCHAR(50));
CREATE TABLE system_settings (id SERIAL PRIMARY KEY, setting_key VARCHAR(100), setting_value VARCHAR(255));
INSERT INTO vendor_contacts (name, service_type) VALUES ('CloudProvider Inc', 'Infrastructure');
INSERT INTO vendor_contacts (name, service_type) VALUES ('HR Solutions Corp', 'Personnel');
INSERT INTO support_tickets (employee_id, description, status) VALUES (1, 'Login issue', 'OPEN');
INSERT INTO support_tickets (employee_id, description, status) VALUES (3, 'Access request', 'PENDING');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_employees', '500');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('theme', 'dark');
ALTER TABLE vendor_contacts ADD COLUMN contract_expiry DATE;
ALTER TABLE support_tickets ADD COLUMN created_by VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN is_locked BOOLEAN;
UPDATE vendor_contacts SET contract_expiry = '2025-01-01' WHERE id = 1;
UPDATE vendor_contacts SET contract_expiry = '2025-06-01' WHERE id = 2;
UPDATE support_tickets SET created_by = 'admin_user' WHERE id = 1;
UPDATE support_tickets SET created_by = 'admin_user' WHERE id = 2;
UPDATE system_settings SET is_locked = FALSE WHERE id = 1;
UPDATE system_settings SET is_locked = TRUE WHERE id = 2;
CREATE TABLE training_programs (id SERIAL PRIMARY KEY, title VARCHAR(255), duration_hours INTEGER);
CREATE TABLE course_enrollments (id SERIAL PRIMARY KEY, employee_id INTEGER, program_id INTEGER, enrollment_date DATE);
INSERT INTO training_programs (title, duration_hours) VALUES ('Leadership 101', 20);
INSERT INTO training_programs (title, duration_hours) VALUES ('Technical Writing', 10);
INSERT INTO course_enrollments (employee_id, program_id, enrollment_date) VALUES (1, 1, '2023-09-01');
INSERT INTO course_enrollments (employee_id, program_id, enrollment_date) VALUES (2, 2, '2023-09-05');
ALTER TABLE training_programs ADD COLUMN category VARCHAR(50);
ALTER TABLE course_enrollments ADD COLUMN status VARCHAR(20);
UPDATE training_programs SET category = 'Professional' WHERE id = 1;
UPDATE training_programs SET category = 'Skills' WHERE id = 2;
UPDATE course_enrollments SET status = 'ACTIVE' WHERE id = 1;
UPDATE course_enrollments SET status = 'COMPLETED' WHERE id = 2;
CREATE TABLE office_supplies (id SERIAL PRIMARY KEY, item_name VARCHAR(100), quantity INTEGER);
INSERT INTO office_supplies (item_name, quantity) VALUES ('Laptop', 50);
INSERT INTO office_supplies (item_name, quantity) VALUES ('Mouse', 100);
ALTER TABLE office_supplies ADD COLUMN last_restocked DATE;
UPDATE office_supplies SET last_restocked = '2023-08-01' WHERE id = 1;
UPDATE office_supplies SET last_restocked = '2023-08-15' WHERE id = 2;