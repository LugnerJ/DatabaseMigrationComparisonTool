DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    rank_level INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    priority_level VARCHAR(20),
    notes TEXT
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT,
    reviewer_name VARCHAR(255),
    is_public BOOLEAN
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE,
    asset_type VARCHAR(100),
    purchase_date DATE,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    maintenance_status VARCHAR(50)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
GRANT SELECT ON employee_performance_logs TO app_user_read;
GRANT SELECT ON company_assets TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON company_assets TO app_user_write;

INSERT INTO departments (name, budget, office_location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, office_location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, office_location) VALUES ('Sales', 300000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 92000, 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-08-10', 60000, 2, 'Active');

INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, priority_level) 
VALUES (1, 'Cloud Migration', '2023-01-01', 120, 'High');
INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, priority_level) 
VALUES (2, 'Security Audit', '2023-02-15', 80, 'Critical');

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (1, '2023-12-01', 5, 'Excellent contributions to the cloud team.', 'Manager Bob', TRUE);
INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (2, '2023-12-01', 4, 'Very diligent and detail-oriented.', 'Manager Bob', TRUE);

INSERT INTO company_assets (asset_tag, asset_type, purchase_date, assigned_to_employee_id, maintenance_status) 
VALUES ('LAP-001', 'Laptop', '2022-06-01', 1, 'Good');
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, assigned_to_employee_id, maintenance_status) 
VALUES ('LAP-002', 'Laptop', '2022-07-15', 2, 'Good');
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, assigned_to_employee_id, maintenance_status) 
VALUES ('MON-001', 'Monitor', '2023-01-10', 1, 'Good');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE company_assets ADD COLUMN replacement_value NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;

INSERT INTO departments (name, budget, office_location, internal_code) VALUES ('Marketing', 200000.00, 'Building D', 'MKT01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, middle_name) 
VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2022-03-01', 75000, 3, 'Active', 'James');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, middle_name) 
VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2022-09-12', 72000, 1, 'Active', 'Ann');

INSERT INTO company_assets (asset_tag, asset_type, purchase_date, assigned_to_employee_id, maintenance_status, replacement_value) 
VALUES ('TAB-001', 'Tablet', '2023-05-20', 3, 'New', 500.00);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, assigned_to_employee_id, maintenance_status, replacement_value) 
VALUES ('PHN-001', 'Phone', '2023-06-01', 2, 'New', 800.00);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE project_assignments SET milestone_count = 5 WHERE priority_level = 'High';
UPDATE project_assignments SET milestone_count = 10 WHERE priority_level = 'Critical';

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (3, '2024-01-15', 3, 'Good performance, room for growth.', 'Manager Alice', FALSE);

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_performance_logs ALTER COLUMN is_public SET DEFAULT FALSE;

UPDATE employees SET personal_phone = '555-0101' WHERE first_name = 'John';
UPDATE employees SET personal_phone = '555-0102' WHERE first_name = 'Jane';
UPDATE employees SET personal_phone = '555-0103' WHERE first_name = 'Alice';

INSERT INTO departments (name, budget, office_location, internal_code) VALUES ('Finance', 400000.00, 'Building E', 'FIN01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES ('Diana', 'Prince', 'diana.prince@corp.com', '2023-11-01', 95000, 4, 'Active');

ALTER TABLE project_assignments ADD COLUMN current_status VARCHAR(50);
UPDATE project_assignments SET current_status = 'In Progress';

INSERT INTO company_assets (asset_tag, asset_type, purchase_date, maintenance_status, replacement_value) 
VALUES ('SRV-001', 'Server', '2023-12-01', 'Operational', 5000.00);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, maintenance_status, replacement_value) 
VALUES ('SRV-002', 'Server', '2023-12-01', 'Operational', 5000.00);

UPDATE employees SET rank_level = 2 WHERE salary > 80000;
UPDATE employees SET rank_level = 3 WHERE salary > 90000;

ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
UPDATE project_assignments SET project_manager_id = 1 WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET project_manager_id = 2 WHERE project_name = 'Security Audit';

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (4, '2024-02-01', 5, 'Exceptional hire.', 'Director Smith', TRUE);

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
UPDATE employees SET emergency_contact = 'Contact Name 1' WHERE employee_id = 1;
UPDATE employees SET emergency_contact = 'Contact Name 2' WHERE employee_id = 2;
UPDATE employees SET emergency_contact = 'Contact Name 3' WHERE employee_id = 3;
UPDATE employees SET emergency_contact = 'Contact Name 4' WHERE employee_id = 4;

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 1 WHERE office_location = 'Building A';
UPDATE departments SET floor_number = 2 WHERE office_location = 'Building B';
UPDATE departments SET floor_number = 3 WHERE office_location = 'Building C';
UPDATE departments SET floor_number = 1 WHERE office_location = 'Building D';
UPDATE departments SET floor_number = 2 WHERE office_location = 'Building E';

INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, priority_level, current_status, milestone_count, project_manager_id) 
VALUES (4, 'Financial Reporting', '2024-03-01', 200, 'Medium', 'Not Started', 2, 4);

INSERT INTO company_assets (asset_tag, asset_type, purchase_date, maintenance_status, replacement_value) 
VALUES ('NET-001', 'Network Switch', '2024-01-05', 'Operational', 1200.00);

UPDATE employees SET salary = salary + 1000 WHERE hire_date < '2022-01-01';

ALTER TABLE employees ADD COLUMN certifications TEXT;
UPDATE employees SET certifications = 'AWS Certified' WHERE employee_id = 1;
UPDATE employees SET certifications = 'CISSP' WHERE employee_id = 2;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
UPDATE departments SET department_head_id = 2 WHERE name = 'Engineering';
UPDATE departments SET department_head_id = 4 WHERE name = 'Finance';

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (1, '2024-03-15', 5, 'Continuous improvement.', 'Manager Bob', TRUE);

ALTER TABLE company_assets ADD COLUMN last_serviced_date DATE;
UPDATE company_assets SET last_serviced_date = CURRENT_DATE WHERE maintenance_status = 'Operational';

INSERT INTO project_assignments (employee_id, project_name, start_date, hours_allocated, priority_level, current_status, milestone_count, project_manager_id) 
VALUES (3, 'HR Portal Update', '2024-04-01', 50, 'Low', 'Planned', 1, 3);

UPDATE departments SET budget = budget + 50000 WHERE name = 'Marketing';

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_remote = TRUE WHERE employee_id = 3;

ALTER TABLE departments ADD COLUMN site_code VARCHAR(5);
UPDATE departments SET site_code = 'SITE1' WHERE name = 'Engineering';
UPDATE departments SET site_code = 'SITE2' WHERE name = 'Human Resources';
UPDATE departments SET site_code = 'SITE1' WHERE name = 'Sales';
UPDATE departments SET site_code = 'SITE3' WHERE name = 'Marketing';
UPDATE departments SET site_code = 'SITE3' WHERE name = 'Finance';

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (2, '2024-04-01', 5, 'Highly reliable.', 'Manager Bob', TRUE);

ALTER TABLE employees ADD COLUMN access_key_hash VARCHAR(64);
ALTER TABLE company_assets ADD COLUMN model_name VARCHAR(100);
UPDATE company_assets SET model_name = 'ThinkPad' WHERE asset_type = 'Laptop';
UPDATE company_assets SET model_name = 'Dell P24' WHERE asset_type = 'Monitor';
UPDATE company_assets SET model_name = 'iPad Pro' WHERE asset_type = 'Tablet';
UPDATE company_assets SET model_name = 'iPhone 15' WHERE asset_type = 'Phone';
UPDATE company_assets SET model_name = 'Cisco 2960' WHERE asset_type = 'Network Switch';

UPDATE employees SET access_key_hash = 'sha256-hash-value-001' WHERE employee_id = 1;
UPDATE employees SET access_key_hash = 'sha256-hash-value-002' WHERE employee_id = 2;
UPDATE employees SET access_key_hash = 'sha256-hash-value-003' WHERE employee_id = 3;
UPDATE employees SET access_key_hash = 'sha256-hash-value-004' WHERE employee_id = 4;

ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE project_assignments SET budget_estimate = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET budget_estimate = 20000.00 WHERE project_name = 'Security Audit';
UPDATE project_assignments SET budget_estimate = 10000.00 WHERE project_name = 'Financial Reporting';
UPDATE project_assignments SET budget_estimate = 5000.00 WHERE project_name = 'HR Portal Update';

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (3, '2024-04-10', 4, 'Improved significantly.', 'Manager Alice', TRUE);

UPDATE departments SET budget = budget * 1.02 WHERE site_code = 'SITE1';
UPDATE departments SET budget = budget * 1.01 WHERE site_code = 'SITE2';
UPDATE departments SET budget = budget * 1.05 WHERE site_code = 'SITE3';

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES ('Eve', 'Adams', 'eve.adams@corp.com', '2024-05-01', 65000, 2, 'Active');

INSERT INTO company_assets (asset_tag, asset_type, purchase_date, maintenance_status, replacement_value, model_name) 
VALUES ('LAP-003', 'Laptop', '2024-05-05', 'New', 1200.00, 'ThinkPad');

ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
UPDATE employees SET desk_location = 'A-101' WHERE employee_id = 1;
UPDATE employees SET desk_location = 'A-102' WHERE employee_id = 2;
UPDATE employees SET desk_location = 'B-201' WHERE employee_id = 3;
UPDATE employees SET desk_location = 'E-201' WHERE employee_id = 4;

INSERT INTO employee_performance_logs (employee_id, review_date, rating, feedback, reviewer_name, is_public) 
VALUES (5, '2024-05-15', 3, 'Welcome onboard.', 'Manager Alice', TRUE);

UPDATE project_assignments SET end_date = '2024-12-31' WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET end_date = '2024-06-30' WHERE project_name = 'Security Audit';
UPDATE project_assignments SET end_date = '2024-09-01' WHERE project_name = 'Financial Reporting';
UPDATE project_assignments SET end_date = '2024-07-01' WHERE project_name = 'HR Portal Update'