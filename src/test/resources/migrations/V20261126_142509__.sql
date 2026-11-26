DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(department_id),
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_name TEXT,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO junior_dev_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (title, start_date, priority, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, start_date, priority, status) VALUES ('Website Redesign', '2023-02-01', 2, 'Planning');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date) VALUES (1, 1, 'Setup AWS', 'Configure VPC and EC2 instances', '2023-06-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date) VALUES (1, 2, 'Database Schema', 'Create primary tables', '2023-06-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date) VALUES (2, 3, 'Wireframes', 'Draft UI for home page', '2023-07-01 17:00:00');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'HR';
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE projects SET cost_estimate = 50000 WHERE project_id = 1;
UPDATE projects SET cost_estimate = 25000 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 3;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('project_members', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('project_tasks', 'INSERT', 'admin');

CREATE TABLE office_supplies (
    supply_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    quantity INT,
    unit_cost NUMERIC(10, 2)
);

INSERT INTO office_supplies (item_name, quantity, unit_cost) VALUES ('Paper Reams', 50, 5.50);
INSERT INTO office_supplies (item_name, quantity, unit_cost) VALUES ('Pens Box', 20, 12.00);
INSERT INTO office_supplies (item_name, quantity, unit_cost) VALUES ('Staplers', 5, 15.00);

CREATE TABLE room_bookings (
    booking_id SERIAL PRIMARY KEY,
    room_name VARCHAR(50),
    booked_by INT REFERENCES employees(employee_id),
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

INSERT INTO room_bookings (room_name, booked_by, start_time, end_time) VALUES ('Conference Room A', 1, '2023-09-01 09:00:00', '2023-09-01 10:00:00');
INSERT INTO room_bookings (room_name, booked_by, start_time, end_time) VALUES ('Meeting Room B', 2, '2023-09-01 11:00:00', '2023-09-01 12:00:00');

CREATE TABLE external_vendors (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255),
    contract_start_date DATE
);

INSERT INTO external_vendors (vendor_name, contact_email, contract_start_date) VALUES ('Office Depot', 'sales@officedepot.com', '2023-01-01');
INSERT INTO external_vendors (vendor_name, contact_email, contract_start_date) VALUES ('Cloud Services Inc', 'support@cloud.com', '2023-03-01');

CREATE TABLE training_programs (
    training_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    duration_days INT
);

INSERT INTO training_programs (title, duration_days) VALUES ('SQL Optimization', 2);
INSERT INTO training_programs (title, duration_days) VALUES ('Leadership Skills', 3);

CREATE TABLE certifications (
    cert_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    title VARCHAR(255),
    date_obtained DATE
);

INSERT INTO certifications (employee_id, title, date_obtained) VALUES (1, 'AWS Solutions Architect', '2023-05-10');
INSERT INTO certifications (employee_id, title, date_obtained) VALUES (2, 'PostgreSQL Certified', '2023-06-20');

CREATE TABLE feedback_logs (
    feedback_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    comment TEXT,
    rating INT
);

INSERT INTO feedback_logs (employee_id, comment, rating) VALUES (1, 'Great environment', 5);
INSERT INTO feedback_logs (employee_id, comment, rating) VALUES (2, 'Good project flow', 4);

CREATE TABLE meeting_minutes (
    minute_id SERIAL PRIMARY KEY,
    meeting_topic VARCHAR(255),
    summary TEXT
);

INSERT INTO meeting_minutes (meeting_topic, summary) VALUES ('Kickoff', 'Discussed project scope');
INSERT INTO meeting_minutes (meeting_topic, summary) VALUES ('Budget Review', 'Adjusted quarterly spend');