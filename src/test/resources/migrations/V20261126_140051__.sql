DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employee_records(employee_id)
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee_records(employee_id),
    review_date DATE,
    rating INT,
    comments TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INT REFERENCES employee_records(employee_id),
    hours_allocated INT,
    start_date DATE,
    end_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_records TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON system_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building A', 300000);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 400000);

INSERT INTO employee_records (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 'Active');
INSERT INTO employee_records (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000, 'Active');
INSERT INTO employee_records (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000, 'Active');
INSERT INTO employee_records (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 92000, 'Active');
INSERT INTO employee_records (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Edward', 'Norton', 'ed@company.com', '2018-05-30', 88000, 'Active');

INSERT INTO project_tasks (title, description, priority, due_date, assigned_to) VALUES ('Database Migration', 'Migrate production data', 1, '2023-12-01', 1);
INSERT INTO project_tasks (title, description, priority, due_date, assigned_to) VALUES ('API Documentation', 'Update Swagger docs', 2, '2023-12-15', 2);
INSERT INTO project_tasks (title, description, priority, due_date, assigned_to) VALUES ('Quarterly Review', 'Employee performance review', 3, '2023-12-20', 3);
INSERT INTO project_tasks (title, description, priority, due_date, assigned_to) VALUES ('Market Research', 'Analyze Q4 trends', 2, '2024-01-10', 4);
INSERT INTO project_tasks (title, description, priority, due_date, assigned_to) VALUES ('Tax Audit', 'Review annual reports', 1, '2024-02-01', 5);

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-06-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-06-01', 4, 'Very good work');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-06-01', 5, 'Exceptional support');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (4, '2023-06-01', 3, 'Needs more focus on KPIs');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (5, '2023-06-01', 4, 'Consistent performer');

INSERT INTO project_assignments (project_name, employee_id, hours_allocated, start_date, end_date) VALUES ('Titan', 1, 160, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (project_name, employee_id, hours_allocated, start_date, end_date) VALUES ('Titan', 2, 120, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (project_name, employee_id, hours_allocated, start_date, end_date) VALUES ('Internal HR Tool', 3, 80, '2023-03-01', '2023-06-30');
INSERT INTO project_assignments (project_name, employee_id, hours_allocated, start_date, end_date) VALUES ('Marketing Reach', 4, 200, '2023-04-01', '2023-12-31');
INSERT INTO project_assignments (project_name, employee_id, hours_allocated, start_date, end_date) VALUES ('Financial Reporting', 5, 100, '2023-02-01', '2023-08-31');

INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Table departments initialized');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Table employee_records initialized');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Table project_tasks initialized');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Table employee_performance initialized');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Table system_logs initialized');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Table project_assignments initialized');

ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN address TEXT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INT;
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;