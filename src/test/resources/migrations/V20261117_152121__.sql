DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    join_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER DEFAULT 1,
    dept_id INTEGER,
    manager_id INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    bio TEXT
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_worked NUMERIC(5, 2),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    role_title VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Human Resources', 100000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (3, 'Marketing', 250000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (4, 'Sales', 300000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (5, 'Support', 150000.00);

INSERT INTO employees (emp_id, username, email, first_name, last_name, dept_id) VALUES (1, 'admin', 'admin@corp.com', 'System', 'Admin', 1);
INSERT INTO employees (emp_id, username, email, first_name, last_name, dept_id) VALUES (2, 'jdoe', 'jdoe@corp.com', 'John', 'Doe', 1);
INSERT INTO employees (emp_id, username, email, first_name, last_name, dept_id) VALUES (3, 'asmith', 'asmith@corp.com', 'Alice', 'Smith', 2);
INSERT INTO employees (emp_id, username, email, first_name, last_name, dept_id) VALUES (4, 'bwayne', 'bwayne@corp.com', 'Bruce', 'Wayne', 3);
INSERT INTO employees (emp_id, username, email, first_name, last_name, dept_id) VALUES (5, 'ckent', 'ckent@corp.com', 'Clark', 'Kent', 4);

INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, project_code) VALUES (1, 2, 'Database Migration', 8.5, 'PRJ-001');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, project_code) VALUES (2, 3, 'Hiring Process', 4.0, 'PRJ-002');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, project_code) VALUES (3, 4, 'Campaign Setup', 6.0, 'PRJ-003');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, project_code) VALUES (4, 5, 'Client Call', 2.5, 'PRJ-004');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, project_code) VALUES (5, 2, 'Refactoring', 7.0, 'PRJ-001');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, role_title) VALUES (1, 2, 'Internal DB', 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, role_title) VALUES (2, 3, 'HR Portal', 'Project Coordinator');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, role_title) VALUES (3, 4, 'Global Ads', 'Director');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, role_title) VALUES (4, 5, 'Lead Gen', 'Sales Rep');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, role_title) VALUES (5, 2, 'Cloud Infra', 'Architect');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3, 2);
ALTER TABLE work_logs ADD COLUMN approved_by INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;

UPDATE employees SET seniority_level = 'Senior', performance_score = 4.8 WHERE emp_id = 1;
UPDATE employees SET seniority_level = 'Mid', performance_score = 4.2 WHERE emp_id = 2;
UPDATE employees SET seniority_level = 'Junior', performance_score = 3.9 WHERE emp_id = 3;
UPDATE employees SET seniority_level = 'Senior', performance_score = 4.5 WHERE emp_id = 4;
UPDATE employees SET seniority_level = 'Mid', performance_score = 4.0 WHERE emp_id = 5;

UPDATE work_logs SET approved_by = 1 WHERE log_id IN (1, 2, 3, 4, 5);
UPDATE departments SET location_city = 'New York' WHERE dept_id = 1;
UPDATE departments SET location_city = 'London' WHERE dept_id = 2;
UPDATE departments SET location_city = 'Tokyo' WHERE dept_id = 3;
UPDATE departments SET location_city = 'Berlin' WHERE dept_id = 4;
UPDATE departments SET location_city = 'Paris' WHERE dept_id = 5;

UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 1;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 2;
UPDATE project_assignments SET priority_level = 3 WHERE assignment_id = 3;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 4;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 5;

INSERT INTO employee_details (detail_id, emp_id, city, bio) VALUES (1, 1, 'New York', 'Admin user profile');
INSERT INTO employee_details (detail_id, emp_id, city, bio) VALUES (2, 2, 'New York', 'Developer profile');
INSERT INTO employee_details (detail_id, emp_id, city, bio) VALUES (3, 3, 'London', 'HR profile');
INSERT INTO employee_details (detail_id, emp_id, city, bio) VALUES (4, 4, 'Tokyo', 'Marketing profile');
INSERT INTO employee_details (detail_id, emp_id, city, bio) VALUES (5, 5, 'Berlin', 'Sales profile');

ALTER TABLE employees RENAME COLUMN salary_grade TO grade;
ALTER TABLE work_logs RENAME COLUMN task_description TO description;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_assignments RENAME COLUMN role_title TO job_title;
ALTER TABLE employee_details RENAME COLUMN bio TO biography;

SELECT * FROM employees;
SELECT * FROM work_logs;
SELECT * FROM project_assignments;
SELECT * FROM departments;
SELECT * FROM employee_details;