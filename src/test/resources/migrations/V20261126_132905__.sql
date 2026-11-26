DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    manager_name VARCHAR(100)
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_code VARCHAR(20),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    assigned_by VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON roles TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON roles TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO roles (role_id, role_name, access_level) VALUES (1, 'Admin', 10);
INSERT INTO roles (role_id, role_name, access_level) VALUES (2, 'Manager', 5);
INSERT INTO roles (role_id, role_name, access_level) VALUES (3, 'Developer', 2);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name) VALUES (10, 'Engineering', 'NYC-01', 500000.00, 'Alice');
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name) VALUES (20, 'Marketing', 'LON-02', 250000.00, 'Bob');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade) VALUES (1001, 'John', 'Doe', 'john.doe@example.com', 10, 3, '2023-01-15', 4);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade) VALUES (1002, 'Jane', 'Smith', 'jane.smith@example.com', 20, 2, '2022-05-20', 6);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by) VALUES (501, 1001, 'PRJ-ALPHA', '2023-02-01', '2024-02-01', 100, 'Admin');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by) VALUES (502, 1002, 'PRJ-BETA', '2023-06-01', '2024-06-01', 50, 'Admin');
ALTER TABLE roles ADD COLUMN description VARCHAR(255);
ALTER TABLE roles ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_reached BOOLEAN DEFAULT FALSE;
INSERT INTO roles (role_id, role_name, access_level, description, last_updated) VALUES (4, 'Intern', 1, 'Temporary role', CURRENT_TIMESTAMP);
INSERT INTO roles (role_id, role_name, access_level, description, last_updated) VALUES (5, 'Contractor', 3, 'Short term agreement', CURRENT_TIMESTAMP);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name, internal_code, cost_center) VALUES (30, 'HR', 'BER-03', 100000.00, 'Charlie', 'HR-DEPT', 9001);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name, internal_code, cost_center) VALUES (40, 'Sales', 'TOK-04', 300000.00, 'David', 'SLS-DEPT', 9002);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade, phone_number, emergency_contact) VALUES (1003, 'Eve', 'Brown', 'eve.brown@example.com', 30, 4, '2024-01-01', 1, '555-0101', 'Family');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade, phone_number, emergency_contact) VALUES (1004, 'Frank', 'White', 'frank.white@example.com', 40, 5, '2024-02-15', 3, '555-0102', 'Partner');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by, project_status, milestone_reached) VALUES (503, 1003, 'PRJ-GAMMA', '2024-03-01', '2024-09-01', 100, 'Manager', 'Active', FALSE);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by, project_status, milestone_reached) VALUES (504, 1004, 'PRJ-DELTA', '2024-04-01', '2024-10-01', 80, 'Manager', 'Pending', FALSE);
ALTER TABLE roles ADD COLUMN sys_owner VARCHAR(50) DEFAULT 'admin';
ALTER TABLE roles ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN region_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN certifications VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN dependency_list VARCHAR(255);
INSERT INTO roles (role_id, role_name, access_level, description, last_updated, sys_owner, verification_hash) VALUES (6, 'Guest', 0, 'Restricted read', CURRENT_TIMESTAMP, 'admin', 'hash123');
INSERT INTO roles (role_id, role_name, access_level, description, last_updated, sys_owner, verification_hash) VALUES (7, 'Auditor', 4, 'Read only', CURRENT_TIMESTAMP, 'admin', 'hash456');
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name, internal_code, cost_center, region_name, is_remote_friendly) VALUES (50, 'Support', 'SEA-05', 150000.00, 'Frank', 'SUP-DEPT', 9003, 'North America', TRUE);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name, internal_code, cost_center, region_name, is_remote_friendly) VALUES (60, 'Security', 'PAR-06', 400000.00, 'Grace', 'SEC-DEPT', 9004, 'Europe', FALSE);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade, phone_number, emergency_contact, certifications, preferred_language) VALUES (1005, 'Grace', 'Lee', 'grace.lee@example.com', 50, 6, '2024-03-10', 2, '555-0103', 'Parent', 'None', 'EN');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade, phone_number, emergency_contact, certifications, preferred_language) VALUES (1006, 'Hank', 'Miller', 'hank.miller@example.com', 60, 7, '2024-04-20', 8, '555-0104', 'Spouse', 'CISSP', 'EN');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by, project_status, milestone_reached, priority_level, dependency_list) VALUES (505, 1005, 'PRJ-EPSILON', '2024-05-01', '2024-12-01', 100, 'Admin', 'Active', TRUE, 2, 'None');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by, project_status, milestone_reached, priority_level, dependency_list) VALUES (506, 1006, 'PRJ-ZETA', '2024-06-01', '2024-12-31', 90, 'Admin', 'Active', FALSE, 3, 'PRJ-EPSILON');
ALTER TABLE roles ADD COLUMN security_classification INTEGER DEFAULT 1;
ALTER TABLE roles ADD COLUMN change_history VARCHAR(500);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE employee_details ADD COLUMN workspace_id INTEGER;
ALTER TABLE employee_details ADD COLUMN hardware_serial VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
INSERT INTO roles (role_id, role_name, access_level, description, last_updated, sys_owner, verification_hash, security_classification, change_history) VALUES (8, 'Admin-ReadOnly', 1, 'Restricted Admin', CURRENT_TIMESTAMP, 'root', 'hash789', 2, 'Initial creation');
INSERT INTO roles (role_id, role_name, access_level, description, last_updated, sys_owner, verification_hash, security_classification, change_history) VALUES (9, 'Architect', 6, 'System design', CURRENT_TIMESTAMP, 'root', 'hash999', 3, 'Initial creation');
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name, internal_code, cost_center, region_name, is_remote_friendly, operating_hours_start, operating_hours_end) VALUES (70, 'R&D', 'HEL-07', 800000.00, 'Heidi', 'RD-DEPT', 9005, 'Nordics', TRUE, '08:00:00', '18:00:00');
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, manager_name, internal_code, cost_center, region_name, is_remote_friendly, operating_hours_start, operating_hours_end) VALUES (80, 'Operations', 'BER-08', 600000.00, 'Ivan', 'OPS-DEPT', 9006, 'Europe', FALSE, '09:00:00', '17:00:00');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade, phone_number, emergency_contact, certifications, preferred_language, workspace_id, hardware_serial) VALUES (1007, 'Heidi', 'Klum', 'heidi.klum@example.com', 70, 9, '2024-05-01', 9, '555-0105', 'Friend', 'TOGAF', 'DE', 101, 'HW-A1');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, role_id, hire_date, salary_grade, phone_number, emergency_contact, certifications, preferred_language, workspace_id, hardware_serial) VALUES (1008, 'Ivan', 'Ivanov', 'ivan.ivanov@example.com', 80, 2, '2024-06-01', 7, '555-0106', 'Family', 'PMP', 'RU', 102, 'HW-B2');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by, project_status, milestone_reached, priority_level, dependency_list, budget_override, risk_assessment_score) VALUES (507, 1007, 'PRJ-THETA', '2024-07-01', '2025-01-01', 100, 'Root', 'Active', FALSE, 1, 'None', 50000.00, 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage, assigned_by, project_status, milestone_reached, priority_level, dependency_list, budget_override, risk_assessment_score) VALUES (508, 1008, 'PRJ-IOTA', '2024-08-01', '2025-02-01', 100, 'Root', 'Active', FALSE, 2, 'PRJ-THETA', 25000.00, 3)