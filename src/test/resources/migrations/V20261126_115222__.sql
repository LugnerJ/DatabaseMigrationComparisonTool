DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS company_tasks;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE company_employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INT REFERENCES company_departments(dept_id),
    job_title VARCHAR(50),
    status VARCHAR(20)
);
CREATE TABLE company_projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES company_departments(dept_id),
    priority_level INT,
    description TEXT
);
CREATE TABLE company_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    task_title VARCHAR(200),
    assigned_to INT REFERENCES company_employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_logs (
    log_id INT PRIMARY KEY,
    task_id INT REFERENCES company_tasks(task_id),
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_salaries (
    salary_id INT PRIMARY KEY,
    emp_id INT REFERENCES company_employees(emp_id),
    amount NUMERIC(15, 2),
    effective_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES company_employees(emp_id),
    project_id INT REFERENCES company_projects(project_id),
    role_name VARCHAR(50),
    allocation_percentage NUMERIC(5, 2)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON company_employees TO data_analyst;
GRANT SELECT ON company_projects TO data_analyst;
GRANT SELECT ON company_tasks TO data_analyst;
GRANT SELECT ON task_logs TO data_analyst;
GRANT SELECT ON employee_salaries TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO company_departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'Marketing', 'MKT', 250000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_code, budget) VALUES (3, 'Human Resources', 'HR', 150000.00);
INSERT INTO company_employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, status) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1, 'Manager', 'Active');
INSERT INTO company_employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, status) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 1, 'Developer', 'Active');
INSERT INTO company_employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, status) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2022-06-10', 2, 'Specialist', 'Active');
INSERT INTO company_projects (project_id, project_name, start_date, end_date, dept_id, priority_level, description) VALUES (1001, 'Migration V2', '2023-01-01', '2023-12-31', 1, 1, 'Cloud transition');
INSERT INTO company_projects (project_id, project_name, start_date, end_date, dept_id, priority_level, description) VALUES (1002, 'Global Ads', '2023-02-01', '2023-08-30', 2, 2, 'Seasonal campaign');
INSERT INTO company_tasks (task_id, project_id, task_title, assigned_to, due_date, is_completed) VALUES (5001, 1001, 'Setup Database', 102, '2023-02-15', TRUE);
INSERT INTO company_tasks (task_id, project_id, task_title, assigned_to, due_date, is_completed) VALUES (5002, 1001, 'Configure Networking', 101, '2023-03-01', FALSE);
INSERT INTO task_logs (log_id, task_id, log_entry, recorded_at) VALUES (1, 5001, 'Completed task successfully', CURRENT_TIMESTAMP);
INSERT INTO employee_salaries (salary_id, emp_id, amount, effective_date) VALUES (1, 101, 95000.00, '2023-01-01');
INSERT INTO employee_salaries (salary_id, emp_id, amount, effective_date) VALUES (2, 102, 85000.00, '2023-01-01');
INSERT INTO employee_salaries (salary_id, emp_id, amount, effective_date) VALUES (3, 103, 70000.00, '2023-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, allocation_percentage) VALUES (1, 101, 1001, 'Lead', 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, allocation_percentage) VALUES (2, 102, 1001, 'Contributor', 50.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, allocation_percentage) VALUES (3, 103, 1002, 'Lead', 100.00);
ALTER TABLE company_employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN address VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN birth_date DATE;
ALTER TABLE company_employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE company_employees ADD COLUMN certification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE company_projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE company_projects ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE company_projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE company_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE company_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE company_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE company_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE company_tasks ADD COLUMN creator_id INT;
ALTER TABLE company_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN office_floor INT;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN manager_id INT;
ALTER TABLE company_departments ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN duration_spent INTERVAL;
ALTER TABLE task_logs ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN workstation_ip VARCHAR(45);
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN error_code INT;
ALTER TABLE employee_salaries ADD COLUMN bonus_amount NUMERIC(15, 2);
ALTER TABLE employee_salaries ADD COLUMN tax_deduction NUMERIC(15, 2);
ALTER TABLE employee_salaries ADD COLUMN pension_contribution NUMERIC(15, 2);
ALTER TABLE employee_salaries ADD COLUMN insurance_premium NUMERIC(15, 2);
ALTER TABLE employee_salaries ADD COLUMN currency VARCHAR(3);
ALTER TABLE employee_salaries ADD COLUMN pay_cycle VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_issued VARCHAR(255);