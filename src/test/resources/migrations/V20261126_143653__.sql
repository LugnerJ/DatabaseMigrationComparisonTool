DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS hr_admin_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(50)
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating_score INTEGER,
    reviewer_comments TEXT,
    is_promoted BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_code VARCHAR(20),
    start_date DATE,
    end_date DATE,
    utilization_percentage INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100),
    description TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin_user;
GRANT SELECT, INSERT ON employee_performance TO hr_admin_user;
GRANT SELECT ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_address TEXT;
ALTER TABLE employee_performance ADD COLUMN training_required BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation, department_head, internal_code) VALUES (1, 'Engineering', 'NYC-01', 5000000.00, 'Alice Smith', 'ENG-001');
INSERT INTO departments (department_id, department_name, location_code, budget_allocation, department_head, internal_code) VALUES (2, 'Marketing', 'SF-02', 2000000.00, 'Bob Jones', 'MKT-001');
INSERT INTO departments (department_id, department_name, location_code, budget_allocation, department_head, internal_code) VALUES (3, 'HR', 'CHI-03', 1000000.00, 'Carol White', 'HR-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade, status, phone_number, emergency_contact, work_address) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 5, 'Full-time', '555-0101', 'Jane Doe', '123 Tech Way');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade, status, phone_number, emergency_contact, work_address) VALUES (102, 'Sara', 'Smith', 'sara.smith@corp.com', 2, '2021-03-22', 4, 'Full-time', '555-0102', 'Mike Smith', '456 Market St');
INSERT INTO employee_performance (review_id, employee_id, review_date, rating_score, reviewer_comments, is_promoted, training_required, development_plan) VALUES (1, 101, '2023-12-01', 9, 'Excellent performance.', TRUE, FALSE, 'None');
INSERT INTO project_assignments (assignment_id, employee_id, project_code, start_date, end_date, utilization_percentage, priority_level, project_lead) VALUES (1, 101, 'PROJ-ALPHA', '2024-01-01', '2024-12-31', 100, 1, 'Dave Lead');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('INSERT', 'departments', 'admin', 'Initialize HR Department', 'SID-001');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('INSERT', 'employees', 'admin', 'Add new engineer', 'SID-001');
UPDATE employees SET status = 'Senior' WHERE salary_grade > 4;
UPDATE departments SET budget_allocation = budget_allocation * 1.05 WHERE department_name = 'Engineering';
UPDATE project_assignments SET utilization_percentage = 80 WHERE project_code = 'PROJ-ALPHA';
UPDATE employee_performance SET reviewer_comments = 'Needs focus on documentation' WHERE rating_score < 7;
UPDATE audit_logs SET description = 'Batch Update Complete' WHERE log_id = 1;
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('UPDATE', 'employees', 'admin', 'Upgrade employee status', 'SID-002');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('UPDATE', 'departments', 'admin', 'Budget adjustment', 'SID-002');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('UPDATE', 'project_assignments', 'admin', 'Update allocation', 'SID-002');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('UPDATE', 'employee_performance', 'admin', 'Updated performance feedback', 'SID-002');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('INSERT', 'departments', 'admin', 'Added Sales Dept', 'SID-003');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('INSERT', 'employees', 'admin', 'Added Intern', 'SID-003');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('INSERT', 'project_assignments', 'admin', 'Assigned project', 'SID-003');
INSERT INTO audit_logs (action_type, table_affected, performed_by, description, session_id) VALUES ('INSERT', 'employee_performance', 'admin', 'Initial performance review', 'SID-003');