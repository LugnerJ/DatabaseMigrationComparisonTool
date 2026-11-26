DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status_code INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 0
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 3,
    manager_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER DEFAULT 0,
    is_billable BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_duration INTEGER DEFAULT 0,
    status_text VARCHAR(20) DEFAULT 'PENDING'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 'LA', 250000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('HR', 'CHI', 100000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, status_code) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 1);
INSERT INTO employees (first_name, last_name, email, dept_id, status_code) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 1);
INSERT INTO employees (first_name, last_name, email, dept_id, status_code) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 1);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Database Migration', '2023-01-01', 1);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('UI Redesign', '2023-02-01', 2);
INSERT INTO project_tasks (proj_id, task_description, assigned_to) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO project_tasks (proj_id, task_description, assigned_to) VALUES (1, 'Index Optimization', 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting schema work.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Reviews pending.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Looking into GIN indexes.');
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN weekly_allocation_pct INTEGER;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_name = 'Marketing';
UPDATE departments SET internal_code = 'HR-001' WHERE dept_name = 'HR';
UPDATE employees SET middle_name = 'J' WHERE first_name = 'Alice';
UPDATE projects SET project_tags = 'infrastructure,sql' WHERE proj_name = 'Database Migration';
UPDATE projects SET budget_override = 75000.00 WHERE proj_name = 'Database Migration';
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 1;
UPDATE project_tasks SET completion_percentage = 25 WHERE task_id = 2;
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 2;
UPDATE project_assignments SET is_lead = TRUE, weekly_allocation_pct = 100 WHERE emp_id = 1;
UPDATE project_assignments SET is_lead = FALSE, weekly_allocation_pct = 50 WHERE emp_id = 2;
CREATE TABLE project_archive (
    archive_id SERIAL PRIMARY KEY,
    proj_id INTEGER,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reason TEXT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_stats (
    stat_id SERIAL PRIMARY KEY,
    dept_id INTEGER,
    employee_count INTEGER,
    last_calculated TIMESTAMP
);
CREATE TABLE office_locations (
    loc_id SERIAL PRIMARY KEY,
    city VARCHAR(50),
    country VARCHAR(50),
    capacity INTEGER
);
INSERT INTO office_locations (city, country, capacity) VALUES ('New York', 'USA', 500);
INSERT INTO office_locations (city, country, capacity) VALUES ('Los Angeles', 'USA', 300);
INSERT INTO office_locations (city, country, capacity) VALUES ('Chicago', 'USA', 200);
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'System initialization complete.');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'User permissions updated.');
INSERT INTO department_stats (dept_id, employee_count, last_calculated) VALUES (1, 2, CURRENT_TIMESTAMP);
INSERT INTO department_stats (dept_id, employee_count, last_calculated) VALUES (2, 1, CURRENT_TIMESTAMP);
INSERT INTO department_stats (dept_id, employee_count, last_calculated) VALUES (3, 0, CURRENT_TIMESTAMP);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN is_open BOOLEAN;
ALTER TABLE project_archive ADD COLUMN archived_by VARCHAR(50);
ALTER TABLE project_archive ADD COLUMN status_at_archive VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN source_module VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);
UPDATE office_locations SET timezone = 'EST', is_open = TRUE WHERE city = 'New York';
UPDATE office_locations SET timezone = 'PST', is_open = TRUE WHERE city = 'Los Angeles';
UPDATE office_locations SET timezone = 'CST', is_open = TRUE WHERE city = 'Chicago';
UPDATE system_logs SET source_module = 'AUTH', request_id = 'REQ-001' WHERE log_level = 'INFO';
ALTER TABLE department_stats ADD COLUMN quarterly_revenue NUMERIC(15, 2);
ALTER TABLE department_stats ADD COLUMN efficiency_score INTEGER;
UPDATE department_stats SET quarterly_revenue = 1000000.00, efficiency_score = 90 WHERE dept_id = 1;
UPDATE department_stats SET quarterly_revenue = 500000.00, efficiency_score = 85 WHERE dept_id = 2;
UPDATE department_stats SET quarterly_revenue = 100000.00, efficiency_score = 95 WHERE dept_id = 3;
GRANT SELECT ON office_locations TO application_user;
GRANT SELECT ON system_logs TO application_user;
GRANT SELECT ON department_stats TO application_user;
GRANT SELECT ON project_archive TO application_user;