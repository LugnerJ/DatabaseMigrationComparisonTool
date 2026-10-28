DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS training_programs;
DROP TABLE IF EXISTS leave_requests;
DROP TABLE IF EXISTS salary_records;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (department_id SERIAL PRIMARY KEY, department_name VARCHAR(255) NOT NULL UNIQUE, description TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, budget_allocation NUMERIC(15,2) NOT NULL DEFAULT 0.00, manager_id INTEGER);

CREATE TABLE employees (employee_id SERIAL PRIMARY KEY, first_name VARCHAR(100) NOT NULL, last_name VARCHAR(100) NOT NULL, email VARCHAR(255) NOT NULL UNIQUE, phone_number VARCHAR(20), hire_date DATE NOT NULL, department_id INTEGER NOT NULL REFERENCES departments(department_id), position VARCHAR(150) NOT NULL, salary NUMERIC(12,2) NOT NULL, employment_status VARCHAR(50) DEFAULT 'active', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, birth_date DATE, address TEXT, city VARCHAR(100), country VARCHAR(100));

CREATE TABLE projects (project_id SERIAL PRIMARY KEY, project_name VARCHAR(255) NOT NULL, description TEXT, start_date DATE NOT NULL, end_date DATE, status VARCHAR(50) DEFAULT 'planning', budget NUMERIC(15,2) NOT NULL DEFAULT 0.00, department_id INTEGER NOT NULL REFERENCES departments(department_id), project_manager_id INTEGER REFERENCES employees(employee_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, priority VARCHAR(20) DEFAULT 'medium');

CREATE TABLE project_assignments (assignment_id SERIAL PRIMARY KEY, project_id INTEGER NOT NULL REFERENCES projects(project_id), employee_id INTEGER NOT NULL REFERENCES employees(employee_id), role VARCHAR(100) NOT NULL, start_date DATE NOT NULL, end_date DATE, allocation_percentage NUMERIC(5,2) DEFAULT 100.00, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE performance_reviews (review_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employees(employee_id), reviewer_id INTEGER REFERENCES employees(employee_id), review_date DATE NOT NULL, performance_score NUMERIC(3,1) NOT NULL, comments TEXT, goals TEXT, improvement_areas TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE salary_records (salary_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employees(employee_id), salary_amount NUMERIC(12,2) NOT NULL, bonus NUMERIC(12,2) DEFAULT 0.00, deductions NUMERIC(12,2) DEFAULT 0.00, effective_date DATE NOT NULL, end_date DATE, pay_frequency VARCHAR(20) DEFAULT 'monthly', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE leave_requests (leave_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employees(employee_id), leave_type VARCHAR(100) NOT NULL, start_date DATE NOT NULL, end_date DATE NOT NULL, number_of_days NUMERIC(5,2) NOT NULL, status VARCHAR(50) DEFAULT 'pending', approver_id INTEGER REFERENCES employees(employee_id), reason TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE training_programs (training_id SERIAL PRIMARY KEY, program_name VARCHAR(255) NOT NULL, description TEXT, category VARCHAR(100) NOT NULL, duration_hours NUMERIC(5,2) NOT NULL, instructor_name VARCHAR(150), start_date DATE NOT NULL, end_date DATE, cost NUMERIC(12,2) DEFAULT 0.00, capacity INTEGER NOT NULL DEFAULT 1, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE user_roles (role_id SERIAL PRIMARY KEY, user_name VARCHAR(100) NOT NULL, role_type VARCHAR(50) NOT NULL, permissions TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, table_name VARCHAR(100) NOT NULL, operation VARCHAR(20) NOT NULL, user_name VARCHAR(100) NOT NULL, change_details TEXT, affected_row_id INTEGER, operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP, ip_address VARCHAR(50), session_id VARCHAR(100));

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

GRANT CONNECT ON DATABASE migration_db TO app_admin, app_user, app_readonly;
GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
commit;
INSERT INTO departments (department_name, description, budget_allocation) VALUES ('Human Resources', 'Manages recruitment, payroll, and employee relations with comprehensive benefits administration', 500000.00);

INSERT INTO departments (department_name, description, budget_allocation) VALUES ('Information Technology', 'Handles infrastructure, development, support, and technology innovation initiatives', 1500000.00);

INSERT INTO departments (department_name, description, budget_allocation) VALUES ('Finance', 'Manages accounting, budgeting, financial planning, and regulatory compliance', 800000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, position, salary, birth_date, city, country) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 'HR Manager', 75000.00, '1985-06-20', 'New York', 'USA');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, position, salary, birth_date, city, country) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-03-10', 2, 'Senior Developer', 95000.00, '1988-09-15', 'San Francisco', 'USA');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, position, salary, birth_date, city, country) VALUES ('Michael', 'Johnson', 'michael.johnson@company.com', '2021-06-01', 3, 'Financial Analyst', 65000.00, '1990-12-05', 'Chicago', 'USA');

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 2 WHERE department_id = 2;
UPDATE departments SET manager_id = 3 WHERE department_id = 3;
commit;

INSERT INTO projects (project_name, description, start_date, end_date, status, budget, department_id, project_manager_id, priority) VALUES ('Cloud Migration Initiative', 'Migrate all systems to cloud infrastructure with comprehensive testing and validation procedures', '2024-01-01', '2024-12-31', 'in_progress', 250000.00, 2, 2, 'high');

INSERT INTO projects (project_name, description, start_date, end_date, status, budget, department_id, project_manager_id, priority) VALUES ('Employee Portal Redesign', 'Complete overhaul of internal employee portal with modern user interface and enhanced functionality', '2024-02-15', '2024-09-30', 'planning', 150000.00, 2, 2, 'medium');

INSERT INTO project_assignments (project_id, employee_id, role, start_date, allocation_percentage) VALUES (1, 2, 'Project Lead', '2024-01-01', 100.00);

INSERT INTO project_assignments (project_id, employee_id, role, start_date, allocation_percentage) VALUES (2, 2, 'Consultant', '2024-02-15', 50.00);

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, performance_score, comments, goals, improvement_areas) VALUES (1, 2, '2024-01-30', 4.5, 'Excellent leadership and team management skills demonstrated throughout review period', 'Lead department restructuring initiative and improve operational efficiency', 'Improve technical knowledge in cloud technologies');

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, performance_score, comments, goals, improvement_areas) VALUES (3, 1, '2024-02-10', 4.0, 'Strong analytical skills and attention to detail in financial reporting and analysis', 'Complete advanced accounting certification and implement new reporting systems', 'Enhance presentation skills for stakeholder meetings');

INSERT INTO salary_records (employee_id, salary_amount, effective_date, pay_frequency) VALUES (1, 75000.00, '2024-01-01', 'monthly');

INSERT INTO salary_records (employee_id, salary_amount, effective_date, pay_frequency) VALUES (2, 95000.00, '2024-01-01', 'monthly');

INSERT INTO salary_records (employee_id, salary_amount, effective_date, pay_frequency) VALUES (3, 65000.00, '2024-01-01', 'monthly');

INSERT INTO leave_requests (employee_id, leave_type, start_date, end_date, number_of_days, status, approver_id, reason) VALUES (1, 'vacation', '2024-04-01', '2024-04-10', 10.00, 'approved', 2, 'Annual vacation with family');

INSERT INTO leave_requests (employee_id, leave_type, start_date, end_date, number_of_days, status, approver_id, reason) VALUES (3, 'sick_leave', '2024-03-15', '2024-03-15', 1.00, 'pending', 1, 'Medical appointment with specialist');

INSERT INTO training_programs (program_name, description, category, duration_hours, start_date, capacity, cost) VALUES ('Advanced SQL Optimization', 'Learn performance tuning techniques for databases including indexing and query optimization strategies', 'Technical', 16.00, '2024-04-15', 20, 5000.00);

INSERT INTO training_programs (program_name, description, category, duration_hours, start_date, capacity, cost) VALUES ('Leadership Excellence', 'Develop management and leadership capabilities through intensive interactive workshops and mentoring', 'Soft Skills', 24.00, '2024-05-01', 15, 7500.00);

INSERT INTO user_roles (user_name, role_type, permissions) VALUES ('app_admin', 'administrator', 'full_access,user_management,system_configuration,audit_access,report_generation');

INSERT INTO user_roles (user_name, role_type, permissions) VALUES ('app_user', 'operator', 'data_read,data_write,report_generation,employee_management');

INSERT INTO user_roles (user_name, role_type, permissions) VALUES ('app_readonly', 'viewer', 'data_read,report_generation,audit_view');

INSERT INTO audit_logs (table_name, operation, user_name, change_details, affected_row_id) VALUES ('employees', 'INSERT', 'app_admin', 'Created new employee record for John Doe with HR Manager position', 1);

INSERT INTO audit_logs (table_name, operation, user_name, change_details, affected_row_id) VALUES ('projects', 'INSERT', 'app_admin', 'Created Cloud Migration Initiative project with high priority status', 1);