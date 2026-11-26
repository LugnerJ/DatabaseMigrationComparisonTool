DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_resources;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    base_salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20)
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    processed_by VARCHAR(100)
);
CREATE TABLE company_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    inventory_count INTEGER,
    last_audited TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employee_performance_logs TO manager_user;
GRANT ALL PRIVILEGES ON TABLE company_resources TO manager_user;
INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-NY-01');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000.00, 'US-CA-02');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 300000.00, 'US-TX-03');
INSERT INTO employees (full_name, email, dept_id, hire_date, base_salary) VALUES ('Alice Smith', 'alice.smith@corp.com', 1, '2020-01-15', 95000);
INSERT INTO employees (full_name, email, dept_id, hire_date, base_salary) VALUES ('Bob Jones', 'bob.jones@corp.com', 1, '2021-03-22', 88000);
INSERT INTO employees (full_name, email, dept_id, hire_date, base_salary) VALUES ('Charlie Davis', 'charlie.davis@corp.com', 2, '2019-11-05', 72000);
INSERT INTO project_assignments (emp_id, project_name, start_date, status_code) VALUES (1, 'Cloud Migration', '2023-01-01', 'ACTIVE');
INSERT INTO project_assignments (emp_id, project_name, start_date, status_code) VALUES (2, 'API Refactoring', '2023-06-01', 'PENDING');
INSERT INTO project_assignments (emp_id, project_name, start_date, status_code) VALUES (3, 'HR Portal Update', '2023-02-15', 'COMPLETED');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, processed_by) VALUES (1, '2023-12-01', 5, 'Excellent performance', 'admin_sys');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, processed_by) VALUES (2, '2023-12-01', 4, 'Good progress on API', 'admin_sys');
INSERT INTO employee_performance_logs (emp_id, review_date, rating, comments, processed_by) VALUES (3, '2023-12-01', 3, 'Steady work', 'admin_sys');
INSERT INTO company_resources (resource_name, inventory_count, last_audited) VALUES ('Laptops', 50, CURRENT_TIMESTAMP);
INSERT INTO company_resources (resource_name, inventory_count, last_audited) VALUES ('Monitors', 100, CURRENT_TIMESTAMP);
INSERT INTO company_resources (resource_name, inventory_count, last_audited) VALUES ('Keyboards', 120, CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50) DEFAULT 'Junior';
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE employee_performance_logs ADD COLUMN training_recommendation VARCHAR(255);
ALTER TABLE employee_performance_logs ADD COLUMN improvement_area TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN final_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance_logs ADD COLUMN next_review_due DATE;
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_resources ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE company_resources ADD COLUMN purchase_price NUMERIC(15, 2);
ALTER TABLE company_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE company_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE company_resources ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE company_resources ADD COLUMN status VARCHAR(50);
ALTER TABLE company_resources ADD COLUMN maintenance_schedule_id INTEGER;