DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_emp_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    priority INT DEFAULT 1,
    estimated_hours INT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 95000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, status) VALUES (500, 'Database Migration', '2023-01-01', 101, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1000, 500, 'Schema design', 102, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1001, 500, 'Data validation', 101, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1002, 500, 'Query optimization', 102, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1003, 500, 'User role configuration', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1004, 500, 'Performance testing', 102, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1005, 500, 'Integration setup', 101, 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INT;

UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Lead Architect' WHERE emp_id = 102;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN notes TEXT;

UPDATE projects SET priority_score = 10 WHERE project_id = 500;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 500;

ALTER TABLE departments ADD COLUMN department_head_id INT REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN conference_room_count INT;
ALTER TABLE departments ADD COLUMN annual_review_month INT;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);

UPDATE departments SET department_head_id = 102 WHERE dept_id = 1;

ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INT REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INT REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN complexity_points INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(emp_id);

INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 'Intern');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 'DevOps');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (106, 'Diana', 'Black', 'dblack@corp.com', 'QA');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (107, 'Evan', 'Gray', 'egray@corp.com', 'Support');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (108, 'Fiona', 'Blue', 'fblue@corp.com', 'Design');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (109, 'George', 'Yellow', 'gyellow@corp.com', 'Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, job_title) VALUES (110, 'Hannah', 'Purple', 'hpurple@corp.com', 'HR');

GRANT manager_role TO staff_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM staff_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;
GRANT INSERT, UPDATE ON project_tasks TO staff_user;