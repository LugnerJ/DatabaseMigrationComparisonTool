DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_details(employee_id)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_assigned VARCHAR(50),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    status_code VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 500000.00);
INSERT INTO departments (department_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'US-CA', 250000.00);
INSERT INTO departments (department_id, dept_name, location_code, budget_limit) VALUES (3, 'Human Resources', 'US-TX', 100000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'asmith@example.com', 1, '2020-01-15', 95000);
INSERT INTO employee_details (employee_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bjones@example.com', 1, '2021-03-22', 88000);
INSERT INTO employee_details (employee_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'cbrown@example.com', 2, '2019-11-05', 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (502, 'Brand Refresh', '2023-06-01', '2024-06-01', 2, 103);

INSERT INTO project_members (assignment_id, project_id, employee_id, role_assigned, allocation_percentage) VALUES (1, 501, 101, 'Lead', 100);
INSERT INTO project_members (assignment_id, project_id, employee_id, role_assigned, allocation_percentage) VALUES (2, 501, 102, 'Developer', 80);
INSERT INTO project_members (assignment_id, project_id, employee_id, role_assigned, allocation_percentage) VALUES (3, 502, 103, 'Manager', 50);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code, due_date, estimated_hours, actual_hours) VALUES (1001, 501, 'Setup VPC', 102, 'DONE', '2023-02-01 17:00:00', 20, 18);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code, due_date, estimated_hours, actual_hours) VALUES (1002, 501, 'Database Migration', 102, 'IN_PROGRESS', '2023-03-15 17:00:00', 40, 35);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code, due_date, estimated_hours, actual_hours) VALUES (1003, 502, 'Logo Design', 103, 'TODO', '2023-07-01 17:00:00', 30, 0);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE employee_details SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE employee_details SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 501;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 1003;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user VARCHAR(50)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    updated_by VARCHAR(50)
);

INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('max_connections', '100', 'admin');

CREATE TABLE backup_records (
    backup_id SERIAL PRIMARY KEY,
    backup_date TIMESTAMP,
    status VARCHAR(20),
    storage_path VARCHAR(255)
);

INSERT INTO backup_records (backup_date, status, storage_path) VALUES ('2023-01-01 00:00:00', 'SUCCESS', '/mnt/backups/full_01');
INSERT INTO backup_records (backup_date, status, storage_path) VALUES ('2023-02-01 00:00:00', 'SUCCESS', '/mnt/backups/full_02');

CREATE TABLE vendor_contacts (
    vendor_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(100),
    contact_email VARCHAR(100),
    service_type VARCHAR(50)
);

INSERT INTO vendor_contacts (vendor_id, vendor_name, contact_email, service_type) VALUES (1, 'CloudCorp', 'support@cloudcorp.com', 'Hosting');
INSERT INTO vendor_contacts (vendor_id, vendor_name, contact_email, service_type) VALUES (2, 'SoftSolutions', 'sales@softsolutions.com', 'Software');

CREATE TABLE feedback_forms (
    feedback_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    rating INTEGER,
    comments TEXT
);

INSERT INTO feedback_forms (employee_id, rating, comments) VALUES (101, 5, 'Great work culture');
INSERT INTO feedback_forms (employee_id, rating, comments) VALUES (102, 4, 'Needs better coffee');

CREATE TABLE equipment_inventory (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    assigned_employee_id INTEGER REFERENCES employee_details(employee_id),
    purchase_year INTEGER
);

INSERT INTO equipment_inventory (item_id, item_name, assigned_employee_id, purchase_year) VALUES (1, 'Laptop Pro', 101, 2022);
INSERT INTO equipment_inventory (item_id, item_name, assigned_employee_id, purchase_year) VALUES (2, 'Monitor 27', 102, 2021);

CREATE TABLE leave_requests (
    request_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    start_date DATE,
    end_date DATE,
    request_status VARCHAR(20)
);

INSERT INTO leave_requests (employee_id, start_date, end_date, request_status) VALUES (101, '2023-12-25', '2023-12-31', 'APPROVED');
INSERT INTO leave_requests (employee_id, start_date, end_date, request_status) VALUES (103, '2023-07-04', '2023-07-04', 'PENDING');

CREATE TABLE conference_rooms (
    room_id INTEGER PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INTEGER,
    has_projector BOOLEAN
);

INSERT INTO conference_rooms (room_id, room_name, capacity, has_projector) VALUES (1, 'Apollo', 10, TRUE);
INSERT INTO conference_rooms (room_id, room_name, capacity, has_projector) VALUES (2, 'Zeus', 20, TRUE);

CREATE TABLE room_bookings (
    booking_id SERIAL PRIMARY KEY,
    room_id INTEGER REFERENCES conference_rooms(room_id),
    booking_time TIMESTAMP,
    reserved_by INTEGER REFERENCES employee_details(employee_id)
);

INSERT INTO room_bookings (room_id, booking_time, reserved_by) VALUES (1, '2023-10-10 10:00:00', 101);
INSERT INTO room_bookings (room_id, booking_time, reserved_by) VALUES (2, '2023-10-11 14:00:00', 102);

CREATE TABLE access_keys (
    key_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    access_level VARCHAR(20),
    issued_date DATE
);

INSERT INTO access_keys (employee_id, access_level, issued_date) VALUES (101, 'ADMIN', '2020-01-16');
INSERT INTO access_keys (employee_id, access_level, issued_date) VALUES (102, 'USER', '2021-03-23');

CREATE TABLE software_licenses (
    license_id SERIAL PRIMARY KEY,
    software_name VARCHAR(100),
    expiry_date DATE,
    is_active BOOLEAN
);

INSERT INTO software_licenses (software_name, expiry_date, is_active) VALUES ('Dev IDE', '2025-01-01', TRUE);
INSERT INTO software_licenses (software_name, expiry_date, is_active) VALUES ('Design Tool', '2024-06-01', TRUE);

CREATE TABLE team_notifications (
    notification_id SERIAL PRIMARY KEY,
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO team_notifications (message) VALUES ('New project added: Website Redesign');
INSERT INTO team_notifications (message) VALUES ('Annual review coming up');

CREATE TABLE document_archives (
    document_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    archived_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO document_archives (title) VALUES ('Q1 Financial Report');
INSERT INTO document_archives (title) VALUES ('Employee Handbook 2023');

CREATE TABLE certification_records (
    cert_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    cert_name VARCHAR(100),
    completion_date DATE
);

INSERT INTO certification_records (employee_id, cert_name, completion_date) VALUES (101, 'AWS Solutions Architect', '2022-05-20');
INSERT INTO certification_records (employee_id, cert_name, completion_date) VALUES (102, 'Java Programmer', '2022-08-15');

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE
);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (501, 'Alpha Release', '2023-06-30');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (501, 'Beta Release', '2023-09-30');

CREATE TABLE budget_approvals (
    approval_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    amount_approved NUMERIC(15, 2),
    approved_by INTEGER REFERENCES employee_details(employee_id)
);

INSERT INTO budget_approvals (project_id, amount_approved, approved_by) VALUES (501, 100000.00, 101);
INSERT INTO budget_approvals (project_id, amount_approved, approved_by) VALUES (502, 50000.00, 103)