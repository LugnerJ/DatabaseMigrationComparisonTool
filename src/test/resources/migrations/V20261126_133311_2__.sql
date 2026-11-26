DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    established_date DATE,
    floor_number INTEGER,
    office_building VARCHAR(100),
    department_code VARCHAR(10) UNIQUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    date_of_birth DATE,
    emergency_contact_phone VARCHAR(20),
    job_title VARCHAR(100),
    office_desk_number VARCHAR(10),
    primary_language VARCHAR(50)
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by VARCHAR(100),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    role_in_project VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocated_percentage INTEGER,
    is_remote BOOLEAN,
    region VARCHAR(50),
    project_manager VARCHAR(100),
    client_name VARCHAR(255),
    notes TEXT
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE employee_tasks TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;
INSERT INTO departments (name, budget, head_of_department, established_date, floor_number, office_building, department_code) VALUES ('Engineering', 500000.00, 'Alice Smith', '2020-01-01', 5, 'Main Hall', 'ENG01');
INSERT INTO departments (name, budget, head_of_department, established_date, floor_number, office_building, department_code) VALUES ('Human Resources', 150000.00, 'Bob Jones', '2019-06-15', 2, 'Admin Wing', 'HR01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 95000, 1, 'Lead Architect');
INSERT INTO employee_tasks (employee_id, task_name, status, priority, estimated_hours) VALUES (1, 'Refactor Legacy Code', 'In Progress', 1, 40);
INSERT INTO employee_tasks (employee_id, task_name, status, priority, estimated_hours) VALUES (2, 'Design System Upgrade', 'Pending', 1, 80);
INSERT INTO project_assignments (employee_id, project_name, role_in_project, start_date, allocated_percentage) VALUES (1, 'Cloud Migration', 'DevOps', '2023-01-01', 50);
INSERT INTO project_assignments (employee_id, project_name, role_in_project, start_date, allocated_percentage) VALUES (2, 'System Overhaul', 'Lead', '2023-02-01', 100);
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Developer';
UPDATE departments SET budget = budget * 1.10 WHERE department_code = 'ENG01';
UPDATE employee_tasks SET status = 'Completed' WHERE task_name = 'Refactor Legacy Code';
UPDATE project_assignments SET allocated_percentage = 75 WHERE project_name = 'Cloud Migration';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN client_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN sign_off_by VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN tech_stack_used TEXT;
ALTER TABLE project_assignments ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN stakeholder_contact VARCHAR(255)