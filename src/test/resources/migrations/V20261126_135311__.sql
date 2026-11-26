DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    status VARCHAR(50),
    years_of_experience INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address VARCHAR(500),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    birth_date DATE,
    social_security_number VARCHAR(20)
);
CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    description TEXT,
    log_date DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT ON work_logs TO hr_manager;
GRANT SELECT ON employee_details TO hr_manager;
GRANT SELECT ON project_assignments TO hr_manager;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON work_logs TO junior_developer;
GRANT INSERT ON work_logs TO junior_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN task_category VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN reviewer_id INTEGER;
ALTER TABLE work_logs ADD COLUMN client_billable BOOLEAN;
ALTER TABLE work_logs ADD COLUMN remote_log_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employee_details ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employee_details ADD COLUMN medical_notes TEXT;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN number_of_dependents INTEGER;
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 5000000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Human Resources', 1000000.00, 'Building B', 'Bob Jones');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 2500000.00, 'Building C', 'Charlie Brown');
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 85000.00, 2);
INSERT INTO projects (title, start_date, deadline, priority_level, project_code) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1, 'PRJ-001');
INSERT INTO projects (title, start_date, deadline, priority_level, project_code) VALUES ('Beta Migration', '2023-06-01', '2024-06-01', 2, 'PRJ-002');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (1, 1, 8.0, 'Initial setup', '2023-01-02');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (1, 1, 7.5, 'API integration', '2023-01-03');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (2, 2, 4.0, 'Documentation', '2023-06-05');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (2, 2, 6.0, 'Requirement analysis', '2023-06-06');
UPDATE employees SET status = 'Active', years_of_experience = 5 WHERE first_name = 'John';
UPDATE employees SET status = 'Active', years_of_experience = 8 WHERE first_name = 'Jane';
UPDATE projects SET is_completed = TRUE WHERE project_code = 'PRJ-001';
UPDATE work_logs SET approval_status = 'Approved', task_category = 'Backend' WHERE log_id = 1;
UPDATE work_logs SET approval_status = 'Pending', task_category = 'Management' WHERE log_id = 2;
UPDATE work_logs SET approval_status = 'Pending', task_category = 'Research' WHERE log_id = 3;
UPDATE work_logs SET approval_status = 'Approved', task_category = 'Planning' WHERE log_id = 4;
INSERT INTO employee_details (employee_id, address, phone_number, birth_date) VALUES (1, '123 Maple St', '555-0101', '1990-05-15');
INSERT INTO employee_details (employee_id, address, phone_number, birth_date) VALUES (2, '456 Oak Ave', '555-0102', '1985-08-22');