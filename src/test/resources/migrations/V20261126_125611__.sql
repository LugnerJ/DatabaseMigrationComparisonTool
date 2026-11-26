DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation INTEGER,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    assigned_department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completion_percentage INTEGER,
    assigned_to_employee_id INTEGER REFERENCES employee_details(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assignment_start DATE,
    status_code INTEGER
);

CREATE TABLE users_auth (
    auth_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO guest_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Design', 'Building B', 250000);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 300000);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 400000);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'HR', 'Building E', 100000);

INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 1, 3);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000, 1, 3);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (103, 'Bob', 'Brown', 'b.brown@company.com', '2019-11-05', 75000, 2, 2);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (104, 'Alice', 'White', 'a.white@company.com', '2022-07-19', 68000, 3, 2);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (105, 'Charlie', 'Green', 'c.green@company.com', '2023-01-10', 55000, 4, 1);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, assigned_department_id) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, assigned_department_id) VALUES (502, 'Brand Refresh', '2024-02-01', '2024-06-30', 2, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, assigned_department_id) VALUES (503, 'Sales Portal', '2024-03-01', '2024-09-30', 3, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, assigned_department_id) VALUES (504, 'New Hire Onboarding', '2024-01-15', '2024-05-15', 4, 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_rank, assigned_department_id) VALUES (505, 'Internal API', '2024-04-01', '2025-04-01', 1, 1);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completion_percentage, assigned_to_employee_id) VALUES (1001, 501, 'AWS Setup', 40, 100, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completion_percentage, assigned_to_employee_id) VALUES (1002, 501, 'DB Migration', 80, 50, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completion_percentage, assigned_to_employee_id) VALUES (1003, 502, 'Logo Design', 20, 90, 103);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completion_percentage, assigned_to_employee_id) VALUES (1004, 503, 'CRM Integration', 100, 10, 105);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, completion_percentage, assigned_to_employee_id) VALUES (1005, 504, 'Policy Update', 10, 80, 104);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assignment_start, status_code) VALUES (2001, 101, 501, 'Lead', '2024-01-01', 1);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assignment_start, status_code) VALUES (2002, 102, 501, 'Developer', '2024-01-01', 1);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assignment_start, status_code) VALUES (2003, 103, 502, 'Designer', '2024-02-01', 1);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assignment_start, status_code) VALUES (2004, 105, 503, 'Sales Analyst', '2024-03-01', 1);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, assignment_start, status_code) VALUES (2005, 104, 504, 'Admin', '2024-01-15', 1);

INSERT INTO users_auth (auth_id, username, password_hash, last_login) VALUES (1, 'admin', 'hash1', '2024-05-20 10:00:00');
INSERT INTO users_auth (auth_id, username, password_hash, last_login) VALUES (2, 'jdoe', 'hash2', '2024-05-20 11:00:00');
INSERT INTO users_auth (auth_id, username, password_hash, last_login) VALUES (3, 'jsmith', 'hash3', '2024-05-20 12:00:00');
INSERT INTO users_auth (auth_id, username, password_hash, last_login) VALUES (4, 'bbrown', 'hash4', '2024-05-20 09:00:00');
INSERT INTO users_auth (auth_id, username, password_hash, last_login) VALUES (5, 'awhite', 'hash5', '2024-05-19 15:00:00');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN office_room_number INTEGER;
ALTER TABLE employee_details ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN employee_count_capacity INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE users_auth ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN multi_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_potential INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;

UPDATE employee_details SET phone_number = '555-0100' WHERE employee_id = 101;
UPDATE employee_details SET phone_number = '555-0101' WHERE employee_id = 102;
UPDATE employee_details SET phone_number = '555-0102' WHERE employee_id = 103;
UPDATE employee_details SET phone_number = '555-0103' WHERE employee_id = 104;
UPDATE employee_details SET phone_number = '555-0104' WHERE employee_id = 105;

UPDATE projects SET status = 'Active', budget_total = 100000 WHERE project_id = 501;
UPDATE projects SET status = 'Planning', budget_total = 50000 WHERE project_id = 502;
UPDATE projects SET status = 'Active', budget_total = 75000 WHERE project_id = 503;
UPDATE projects SET status = 'Completed', budget_total = 20000 WHERE project_id = 504;
UPDATE projects SET status = 'Active', budget_total = 150000 WHERE project_id = 505;

UPDATE departments SET is_remote_friendly = TRUE, employee_count_capacity = 50 WHERE department_id = 1;
UPDATE departments SET is_remote_friendly = TRUE, employee_count_capacity = 30 WHERE department_id = 2;
UPDATE departments SET is_remote_friendly = FALSE, employee_count_capacity = 20 WHERE department_id = 3;
UPDATE departments SET is_remote_friendly = TRUE, employee_count_capacity = 40 WHERE department_id = 4;
UPDATE departments SET is_remote_friendly = FALSE, employee_count_capacity = 15 WHERE department_id = 5;

UPDATE project_tasks SET priority_level = 1, complexity_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 2, complexity_score = 8 WHERE task_id = 1002;
UPDATE project_tasks SET priority_level = 3, complexity_score = 3 WHERE task_id = 1003;
UPDATE project_tasks SET priority_level = 1, complexity_score = 7 WHERE task_id = 1004;
UPDATE project_tasks SET priority_level = 4, complexity_score = 2 WHERE task_id = 1005;

UPDATE project_assignments SET hourly_rate = 150, overtime_eligible = TRUE WHERE assignment_id = 2001;
UPDATE project_assignments SET hourly_rate = 120, overtime_eligible = TRUE WHERE assignment_id = 2002;
UPDATE project_assignments SET hourly_rate = 100, overtime_eligible = FALSE WHERE assignment_id = 2003;
UPDATE project_assignments SET hourly_rate = 90, overtime_eligible = FALSE WHERE assignment_id = 2004;
UPDATE project_assignments SET hourly_rate = 80, overtime_eligible = TRUE WHERE assignment_id = 2005;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
REVOKE ALL ON TABLE users_auth FROM PUBLIC;