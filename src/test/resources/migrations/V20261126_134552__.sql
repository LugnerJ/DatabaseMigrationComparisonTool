DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    message TEXT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    rating INTEGER,
    review_date DATE,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05');
INSERT INTO project_tasks (title, description, assigned_to, priority, deadline) VALUES ('Fix Login Bug', 'Resolve issue with SSO integration', 1, 1, '2024-12-01 17:00:00');
INSERT INTO project_tasks (title, description, assigned_to, priority, deadline) VALUES ('Database Migration', 'Migrate production cluster', 2, 2, '2024-12-15 12:00:00');
INSERT INTO employee_performance (employee_id, rating, review_date, comments) VALUES (1, 5, '2024-01-10', 'Excellent performance');
INSERT INTO employee_performance (employee_id, rating, review_date, comments) VALUES (2, 4, '2024-01-10', 'Good performance');
INSERT INTO employee_performance (employee_id, rating, review_date, comments) VALUES (3, 3, '2024-01-10', 'Meets expectations');
INSERT INTO project_assignments (employee_id, project_name, role) VALUES (1, 'Project Alpha', 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_name, role) VALUES (2, 'Project Alpha', 'Backend Engineer');
INSERT INTO system_logs (event_type, message) VALUES ('INFO', 'Application started');
INSERT INTO system_logs (event_type, message) VALUES ('WARN', 'High memory usage');
INSERT INTO system_logs (event_type, message) VALUES ('ERROR', 'Connection timeout');
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON system_logs TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE project_tasks SET status = 'Pending' WHERE task_id = 1;
UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 2;
UPDATE departments SET location = 'New York' WHERE department_id = 1;
UPDATE departments SET location = 'San Francisco' WHERE department_id = 2;
UPDATE departments SET location = 'Chicago' WHERE department_id = 3;
INSERT INTO system_logs (event_type, message) VALUES ('MIGRATION', 'Completed initial data population');
INSERT INTO system_logs (event_type, message) VALUES ('MIGRATION', 'Applied schema updates');
INSERT INTO system_logs (event_type, message) VALUES ('MIGRATION', 'Permissions granted to application_user');
COMMIT;