DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS product_stock;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS branch_locations;
DROP TABLE IF EXISTS system_audit;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS inventory_manager;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE branch_locations (
    branch_id INTEGER PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    region VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255)
);
CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    branch_id INTEGER REFERENCES branch_locations(branch_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    job_title VARCHAR(100),
    salary_grade INTEGER,
    hire_date DATE
);
CREATE TABLE product_stock (
    product_id INTEGER PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE,
    product_name VARCHAR(255),
    category VARCHAR(100),
    unit_price NUMERIC(15, 2),
    min_threshold INTEGER
);
CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES product_stock(product_id),
    change_type VARCHAR(50),
    quantity_delta INTEGER,
    recorded_at TIMESTAMP,
    operator_name VARCHAR(100)
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    staff_id INTEGER REFERENCES department_staff(staff_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    staff_id INTEGER REFERENCES department_staff(staff_id),
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    allocated_hours INTEGER
);
CREATE TABLE system_audit (
    audit_id SERIAL PRIMARY KEY,
    event_description TEXT,
    severity_level VARCHAR(20),
    created_at TIMESTAMP,
    user_involved VARCHAR(100)
);
INSERT INTO branch_locations VALUES (1, 'North Branch', 'New York', 'North East', '2020-01-01', 'north@corp.com');
INSERT INTO branch_locations VALUES (2, 'West Branch', 'Los Angeles', 'West', '2021-05-15', 'west@corp.com');
INSERT INTO department_staff VALUES (101, 1, 'John', 'Doe', 'Manager', 5, '2020-02-01');
INSERT INTO department_staff VALUES (102, 1, 'Jane', 'Smith', 'Analyst', 3, '2020-03-01');
INSERT INTO product_stock VALUES (501, 'P001', 'Widget A', 'Hardware', 19.99, 10);
INSERT INTO product_stock VALUES (502, 'P002', 'Gadget B', 'Electronics', 49.99, 5);
GRANT SELECT ON branch_locations TO reporting_user;
GRANT SELECT ON department_staff TO reporting_user;
GRANT SELECT ON product_stock TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON inventory_logs TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON product_stock TO inventory_manager;
ALTER TABLE branch_locations ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE branch_locations ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN home_address TEXT;
ALTER TABLE product_stock ADD COLUMN supplier_id INTEGER;
ALTER TABLE product_stock ADD COLUMN storage_bin VARCHAR(20);
ALTER TABLE inventory_logs ADD COLUMN reference_number VARCHAR(50);
ALTER TABLE inventory_logs ADD COLUMN reason_code INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE system_audit ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit ADD COLUMN module_name VARCHAR(100);
ALTER TABLE branch_locations ALTER COLUMN city SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN job_title SET NOT NULL;
ALTER TABLE product_stock ALTER COLUMN unit_price SET DEFAULT 0.00;
ALTER TABLE inventory_logs ALTER COLUMN recorded_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocated_hours SET DEFAULT 0;
ALTER TABLE system_audit ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE branch_locations ALTER COLUMN region TYPE VARCHAR(150);
ALTER TABLE department_staff ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE department_staff ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE product_stock ALTER COLUMN product_name TYPE TEXT;
ALTER TABLE inventory_logs ALTER COLUMN change_type TYPE VARCHAR(100);
ALTER TABLE employee_performance ALTER COLUMN reviewer_name TYPE VARCHAR(150);
ALTER TABLE project_assignments ALTER COLUMN project_code TYPE VARCHAR(100);
ALTER TABLE system_audit ALTER COLUMN event_description TYPE TEXT;
ALTER TABLE branch_locations RENAME COLUMN contact_email TO email_address;
ALTER TABLE department_staff RENAME COLUMN hire_date TO date_joined;
ALTER TABLE product_stock RENAME COLUMN min_threshold TO buffer_stock;
ALTER TABLE inventory_logs RENAME COLUMN quantity_delta TO adjustment_amount;
ALTER TABLE employee_performance RENAME COLUMN comments TO performance_notes;
ALTER TABLE project_assignments RENAME COLUMN status TO completion_status;
ALTER TABLE system_audit RENAME COLUMN severity_level TO importance_tier;