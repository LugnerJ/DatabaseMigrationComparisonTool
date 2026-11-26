DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_data;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS authentication_keys;
DROP USER IF EXISTS audit_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE department_hierarchy (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    parent_department_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(50)
);
CREATE TABLE employee_data (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES department_hierarchy(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    security_clearance_level INTEGER DEFAULT 1
);
CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    manager_employee_id INTEGER REFERENCES employee_data(employee_id),
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    employee_id INTEGER REFERENCES employee_data(employee_id),
    role_description TEXT,
    assignment_date DATE
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_data(employee_id),
    review_date DATE,
    rating_score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identifier VARCHAR(100),
    affected_table VARCHAR(100),
    action_description TEXT
);
CREATE TABLE authentication_keys (
    key_id SERIAL PRIMARY KEY,
    hashed_key TEXT,
    expiration_date TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE
);
CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON system_audit_logs TO audit_manager;
GRANT SELECT, INSERT ON employee_performance TO data_analyst;
GRANT SELECT ON employee_data TO data_analyst;
INSERT INTO department_hierarchy (department_id, department_name, cost_center_code) VALUES (1, 'Engineering', 'ENG-001');
INSERT INTO department_hierarchy (department_id, department_name, cost_center_code) VALUES (2, 'Human Resources', 'HR-001');
INSERT INTO department_hierarchy (department_id, department_name, cost_center_code) VALUES (3, 'Finance', 'FIN-001');
INSERT INTO department_hierarchy (department_id, department_name, cost_center_code) VALUES (4, 'Marketing', 'MKT-001');
INSERT INTO department_hierarchy (department_id, department_name, cost_center_code) VALUES (5, 'Operations', 'OPS-001');
INSERT INTO employee_data (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 5);
INSERT INTO employee_data (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 4);
INSERT INTO employee_data (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (103, 'Robert', 'Brown', 'rbrown@corp.com', 2, '2019-07-10', 3);
INSERT INTO employee_data (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (104, 'Alice', 'White', 'awhite@corp.com', 3, '2022-11-05', 6);
INSERT INTO employee_data (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', 4, '2023-02-19', 2);
INSERT INTO project_metadata (project_id, project_name, budget_allocation, start_date, manager_employee_id, priority_level) VALUES (501, 'Alpha', 100000.00, '2023-01-01', 101, 1);
INSERT INTO project_metadata (project_id, project_name, budget_allocation, start_date, manager_employee_id, priority_level) VALUES (502, 'Beta', 250000.50, '2023-06-01', 102, 2);
INSERT INTO project_metadata (project_id, project_name, budget_allocation, start_date, manager_employee_id, priority_level) VALUES (503, 'Gamma', 75000.75, '2024-01-10', 101, 3);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (1, 501, 102, 'Lead Developer', '2023-01-15');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (2, 502, 105, 'Consultant', '2023-06-10');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating_score, comments, reviewer_name) VALUES (1, 101, '2023-12-01', 5, 'Excellent performance.', 'Director A');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating_score, comments, reviewer_name) VALUES (2, 102, '2023-12-01', 4, 'Very good technical skills.', 'Director A');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating_score, comments, reviewer_name) VALUES (3, 103, '2023-12-01', 3, 'Steady progress.', 'Director B');
INSERT INTO system_audit_logs (event_type, user_identifier, affected_table, action_description) VALUES ('INSERT', 'admin', 'department_hierarchy', 'Bulk import of departments');
INSERT INTO system_audit_logs (event_type, user_identifier, affected_table, action_description) VALUES ('INSERT', 'admin', 'employee_data', 'Initial employee migration');
INSERT INTO system_audit_logs (event_type, user_identifier, affected_table, action_description) VALUES ('UPDATE', 'manager_1', 'project_metadata', 'Budget increase for project 501');
ALTER TABLE employee_data ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_data ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employee_data ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_metadata ADD COLUMN internal_codename VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE department_hierarchy ADD COLUMN building_location VARCHAR(100);
ALTER TABLE department_hierarchy ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER DEFAULT 0;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN severity_level INTEGER DEFAULT 0;
ALTER TABLE system_audit_logs ADD COLUMN request_origin VARCHAR(255);
ALTER TABLE authentication_keys ADD COLUMN key_purpose VARCHAR(255);
ALTER TABLE authentication_keys ADD COLUMN last_used TIMESTAMP;
INSERT INTO system_audit_logs (event_type, user_identifier, affected_table, action_description, severity_level) VALUES ('SCHEMA_CHANGE', 'dba', 'all', 'Added auxiliary columns for logging', 1);
UPDATE employee_data SET internal_notes = 'High potential employee' WHERE salary_grade > 4;
UPDATE project_metadata SET is_confidential = TRUE WHERE budget_allocation > 200000;
UPDATE department_hierarchy SET building_location = 'Main Campus' WHERE department_id < 5;
UPDATE employee_performance SET training_hours_completed = 40 WHERE rating_score > 4;