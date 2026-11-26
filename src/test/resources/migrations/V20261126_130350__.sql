DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    hours_allocated INTEGER
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Human Resources', 'London', 200000);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (3, 'Marketing', 'Tokyo', 300000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Software Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 92000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', '2021-06-10', 70000, 2, 'HR Manager');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, status, hours_allocated) VALUES (1, 101, 'Cloud Migration', '2023-01-01', 'In Progress', 120);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, status, hours_allocated) VALUES (2, 102, 'Database Optimization', '2023-02-15', 'Active', 200);
INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments) VALUES (1, 101, '2023-12-01', 5, 'Exceptional work on cloud migration.');
INSERT INTO employee_performance (review_id, employee_id, review_date, rating, comments) VALUES (2, 102, '2023-12-01', 4, 'Very strong technical lead skills.');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN delivery_phase VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(employee_id);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT ON employee_performance TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO project_manager_user;
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO audit_log (table_name, action_type, executed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, executed_by) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, executed_by) VALUES ('departments', 'INSERT', 'admin');
CREATE TABLE training_programs (
    program_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    duration_hours INTEGER,
    certification_required BOOLEAN
);
CREATE TABLE employee_training (
    record_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    program_id INTEGER REFERENCES training_programs(program_id),
    completion_date DATE
);
INSERT INTO training_programs VALUES (1, 'Security Awareness', 2, TRUE);
INSERT INTO training_programs VALUES (2, 'SQL Advanced', 8, FALSE);
INSERT INTO employee_training VALUES (1, 101, 1, '2023-05-01');
INSERT INTO employee_training VALUES (2, 102, 2, '2023-06-01');
CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_type VARCHAR(100),
    purchase_date DATE,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id)
);
INSERT INTO company_assets VALUES (1, 'Laptop', '2022-01-01', 101);
INSERT INTO company_assets VALUES (2, 'Monitor', '2022-01-01', 102);
CREATE TABLE department_stats (
    stat_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    year INTEGER,
    headcount INTEGER
);
INSERT INTO department_stats VALUES (1, 1, 2023, 25);
INSERT INTO department_stats VALUES (2, 2, 2023, 10);
CREATE TABLE office_supplies (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    quantity INTEGER,
    reorder_level INTEGER
);
INSERT INTO office_supplies VALUES (1, 'Stapler', 50, 10);
INSERT INTO office_supplies VALUES (2, 'Paper', 500, 100);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    assignment_id INTEGER REFERENCES project_assignments(assignment_id),
    milestone_name VARCHAR(255),
    target_date DATE
);
INSERT INTO project_milestones VALUES (1, 1, 'Prototype', '2023-06-01');
INSERT INTO project_milestones VALUES (2, 2, 'Alpha Release', '2023-08-01');