DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS supply_inventory;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS service_requests;
DROP TABLE IF EXISTS internal_notes;
DROP USER IF EXISTS db_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    site_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(50),
    capacity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100),
    headcount_limit INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(20),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT,
    reviewer_id INTEGER
);

CREATE TABLE supply_inventory (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    stock_count INTEGER,
    last_restock_date TIMESTAMP,
    warehouse_ref VARCHAR(50)
);

CREATE TABLE client_contacts (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_person VARCHAR(100),
    phone_number VARCHAR(20),
    email_address VARCHAR(255)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    actor_user VARCHAR(50),
    timestamp_occured TIMESTAMP WITH TIME ZONE,
    target_table VARCHAR(50)
);

CREATE TABLE service_requests (
    request_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_contacts(client_id),
    description TEXT,
    severity VARCHAR(20),
    resolved BOOLEAN DEFAULT FALSE
);

CREATE TABLE internal_notes (
    note_id SERIAL PRIMARY KEY,
    author_id INTEGER,
    content TEXT,
    is_private BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

INSERT INTO office_locations (site_name, city, country, capacity) VALUES ('HQ North', 'Berlin', 'Germany', 500);
INSERT INTO office_locations (site_name, city, country, capacity) VALUES ('HQ South', 'Munich', 'Germany', 300);
INSERT INTO departments (dept_name, location_id, budget, headcount_limit) VALUES ('Engineering', 1, 1500000.00, 50);
INSERT INTO departments (dept_name, location_id, budget, headcount_limit) VALUES ('Sales', 2, 800000.00, 30);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Hans', 'Mueller', 'h.m@example.com', 1, 75000.00, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, status) VALUES ('Anna', 'Schmidt', 'a.s@example.com', 2, 65000.00, 'Active');
INSERT INTO supply_inventory (item_name, stock_count, warehouse_ref) VALUES ('Laptop Pro', 25, 'WH-A1');
INSERT INTO supply_inventory (item_name, stock_count, warehouse_ref) VALUES ('Monitor 27', 40, 'WH-B2');
INSERT INTO client_contacts (company_name, contact_person, phone_number, email_address) VALUES ('Tech Corp', 'John Doe', '123456', 'contact@tech.com');
INSERT INTO service_requests (client_id, description, severity) VALUES (1, 'Software License Issue', 'High');
INSERT INTO internal_notes (author_id, content, is_private) VALUES (1, 'Project Alpha launch delayed.', TRUE);
INSERT INTO internal_notes (author_id, content, is_private) VALUES (2, 'Weekly sales meeting scheduled.', FALSE);
INSERT INTO project_assignments (emp_id, project_code, hours_allocated, priority_level) VALUES (1, 'P-001', 120, 1);
INSERT INTO project_assignments (emp_id, project_code, hours_allocated, priority_level) VALUES (2, 'P-002', 80, 2);
INSERT INTO employee_performance (emp_id, review_date, rating, feedback) VALUES (1, '2023-01-15', 5, 'Excellent performance.');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback) VALUES (2, '2023-02-20', 4, 'Good work on sales targets.');
INSERT INTO audit_logs (action_type, actor_user, timestamp_occured, target_table) VALUES ('CREATE', 'admin', CURRENT_TIMESTAMP, 'employees');
INSERT INTO audit_logs (action_type, actor_user, timestamp_occured, target_table) VALUES ('INSERT', 'admin', CURRENT_TIMESTAMP, 'service_requests');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN milestone_check BOOLEAN;
ALTER TABLE service_requests ADD COLUMN assigned_to INTEGER;
ALTER TABLE internal_notes ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE supply_inventory ADD COLUMN cost_per_unit NUMERIC(10, 2);
ALTER TABLE client_contacts ADD COLUMN industry_segment VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;