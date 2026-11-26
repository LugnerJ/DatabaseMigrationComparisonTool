DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS skill_catalog;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE skill_catalog (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(50) NOT NULL UNIQUE,
    category VARCHAR(50)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_skills (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_id INTEGER REFERENCES skill_catalog(skill_id),
    proficiency_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(100),
    assigned_date DATE,
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(20),
    table_name VARCHAR(50),
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO skill_catalog (skill_name, category) VALUES ('SQL', 'Database');
INSERT INTO skill_catalog (skill_name, category) VALUES ('Java', 'Programming');
INSERT INTO skill_catalog (skill_name, category) VALUES ('Project Management', 'Admin');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 75000);
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO hr_manager;
GRANT SELECT ON departments TO project_lead;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
GRANT SELECT, INSERT ON audit_logs TO hr_manager;
GRANT SELECT, INSERT ON audit_logs TO project_lead;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority INTEGER;
ALTER TABLE skill_catalog ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INIT', 'schema', 'admin', 'Initial setup of project database');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('TABLE_CREATION', 'employees', 'admin', 'Added employees table');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('TABLE_CREATION', 'departments', 'admin', 'Added departments table');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('TABLE_CREATION', 'skill_catalog', 'admin', 'Added skill_catalog table');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('TABLE_CREATION', 'employee_skills', 'admin', 'Added employee_skills table');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('TABLE_CREATION', 'project_assignments', 'admin', 'Added project_assignments table');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('USER_GRANTS', 'privileges', 'admin', 'Assigned roles to hr_manager');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('USER_GRANTS', 'privileges', 'admin', 'Assigned roles to project_lead');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET description = 'Main tech hub' WHERE name = 'Engineering';
UPDATE departments SET description = 'People operations' WHERE name = 'HR';
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 2, 4);
INSERT INTO project_assignments (employee_id, project_name, assigned_date, hours_allocated, status, priority) VALUES (1, 'Cloud Migration', '2023-10-01', 120, 'In Progress', 1);
INSERT INTO project_assignments (employee_id, project_name, assigned_date, hours_allocated, status, priority) VALUES (2, 'Office Renovation', '2023-11-01', 40, 'Planned', 3);
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE email = 'john.doe@example.com';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@example.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@example.com';
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('UPDATE', 'employees', 'admin', 'Updated phone numbers and login');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'employee_skills', 'admin', 'Assigned skills to employees');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'project_assignments', 'admin', 'Created new project assignments');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('UPDATE', 'departments', 'admin', 'Added department descriptions');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('UPDATE', 'employees', 'admin', 'Adjusted engineering salaries');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('LOG', 'system', 'admin', 'Migration sequence complete');