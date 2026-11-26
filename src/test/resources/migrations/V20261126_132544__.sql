DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS data_manager;
DROP USER IF EXISTS report_analyst;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER NOT NULL,
    description TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role_id INTEGER REFERENCES roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    acquisition_cost NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(50),
    details TEXT
);

CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO data_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO data_manager;
GRANT SELECT, INSERT, UPDATE ON department_resources TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_manager;
GRANT SELECT ON employees TO report_analyst;
GRANT SELECT ON departments TO report_analyst;
GRANT SELECT ON employee_performance TO report_analyst;
GRANT SELECT ON project_assignments TO report_analyst;

INSERT INTO roles (role_name, access_level, description) VALUES ('Admin', 10, 'Full access');
INSERT INTO roles (role_name, access_level, description) VALUES ('Manager', 5, 'Departmental access');
INSERT INTO roles (role_name, access_level, description) VALUES ('Staff', 1, 'Standard access');

INSERT INTO departments (dept_name, location, budget, established_date) VALUES ('Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO departments (dept_name, location, budget, established_date) VALUES ('Human Resources', 'Building B', 150000.00, '2021-06-15');
INSERT INTO departments (dept_name, location, budget, established_date) VALUES ('Sales', 'Building C', 300000.00, '2019-11-20');

INSERT INTO employees (first_name, last_name, email, role_id, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, role_id, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 2, 2, 80000.00);
INSERT INTO employees (first_name, last_name, email, role_id, dept_id, salary) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 3, 3, 60000.00);

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-12-01', 5, 'Excellent performance', 'Alice Manager');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-12-01', 4, 'Very good work', 'Alice Manager');

INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-06-01', 500);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated) VALUES (3, 'CRM Upgrade', '2024-02-01', '2024-08-01', 300);

INSERT INTO department_resources (dept_id, resource_type, quantity, acquisition_cost) VALUES (1, 'Server', 10, 20000.00);
INSERT INTO department_resources (dept_id, resource_type, quantity, acquisition_cost) VALUES (2, 'Laptop', 5, 5000.00);

INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INITIALIZATION', 'ALL', 'Database schema setup completed');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority VARCHAR(10);
ALTER TABLE roles ADD COLUMN department_specific BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN user_id VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);
ALTER TABLE department_resources ADD COLUMN supplier VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN training_needed BOOLEAN;
ALTER TABLE roles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE roles ADD COLUMN created_by VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN active_project_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependencies TEXT;
ALTER TABLE roles ADD COLUMN category VARCHAR(30);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE departments ADD COLUMN open_positions INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE roles ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN system_component VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN meeting_frequency VARCHAR(20);
ALTER TABLE roles ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN objective_summary TEXT;
ALTER TABLE roles ADD COLUMN encryption_required BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN machine_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE roles ADD COLUMN base_permissions_template VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE roles ADD COLUMN permission_set_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN entry_exit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN documentation_url TEXT;
ALTER TABLE roles ADD COLUMN auto_approve_requests BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN thread_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN agile_sprint_cycle_weeks INTEGER;
ALTER TABLE roles ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN stakeholders_list TEXT;
ALTER TABLE roles ADD COLUMN web_portal_access BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN gateway_id VARCHAR(50)