DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city_name VARCHAR(100) NOT NULL,
    country_code CHAR(2),
    floor_count INTEGER DEFAULT 1,
    building_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    salary_level INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500),
    deadline_date DATE,
    priority_rating INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO office_locations (location_id, city_name, country_code, floor_count, building_code) VALUES (1, 'New York', 'US', 10, 'HQ-A');
INSERT INTO office_locations (location_id, city_name, country_code, floor_count, building_code) VALUES (2, 'Berlin', 'DE', 5, 'EU-B');
INSERT INTO office_locations (location_id, city_name, country_code, floor_count, building_code) VALUES (3, 'Tokyo', 'JP', 20, 'AS-C');
INSERT INTO office_locations (location_id, city_name, country_code, floor_count, building_code) VALUES (4, 'London', 'UK', 8, 'EU-D');
INSERT INTO office_locations (location_id, city_name, country_code, floor_count, building_code) VALUES (5, 'Paris', 'FR', 6, 'EU-E');

INSERT INTO departments (dept_id, dept_name, manager_id, budget_allocation) VALUES (10, 'Engineering', 100, 500000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, budget_allocation) VALUES (20, 'Marketing', 101, 250000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, budget_allocation) VALUES (30, 'Sales', 102, 300000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, budget_allocation) VALUES (40, 'HR', 103, 100000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, budget_allocation) VALUES (50, 'Finance', 104, 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email_address, salary_level, hire_date, department_id, location_id) VALUES (100, 'Alice', 'Smith', 'alice@company.com', 5, '2020-01-15', 10, 1);
INSERT INTO employees (emp_id, first_name, last_name, email_address, salary_level, hire_date, department_id, location_id) VALUES (101, 'Bob', 'Jones', 'bob@company.com', 4, '2020-02-20', 20, 2);
INSERT INTO employees (emp_id, first_name, last_name, email_address, salary_level, hire_date, department_id, location_id) VALUES (102, 'Charlie', 'Brown', 'charlie@company.com', 4, '2021-03-10', 30, 3);
INSERT INTO employees (emp_id, first_name, last_name, email_address, salary_level, hire_date, department_id, location_id) VALUES (103, 'David', 'Davis', 'david@company.com', 3, '2021-05-05', 40, 4);
INSERT INTO employees (emp_id, first_name, last_name, email_address, salary_level, hire_date, department_id, location_id) VALUES (104, 'Eve', 'Evans', 'eve@company.com', 3, '2022-06-12', 50, 5);

INSERT INTO projects (project_id, project_title, deadline_date, priority_rating, dept_id) VALUES (1001, 'Cloud Migration', '2024-12-31', 1, 10);
INSERT INTO projects (project_id, project_title, deadline_date, priority_rating, dept_id) VALUES (1002, 'Brand Overhaul', '2024-11-30', 2, 20);
INSERT INTO projects (project_id, project_title, deadline_date, priority_rating, dept_id) VALUES (1003, 'Global Sales Expansion', '2025-01-15', 1, 30);
INSERT INTO projects (project_id, project_title, deadline_date, priority_rating, dept_id) VALUES (1004, 'Employee Portal', '2024-10-20', 3, 40);
INSERT INTO projects (project_id, project_title, deadline_date, priority_rating, dept_id) VALUES (1005, 'Budget Compliance', '2024-09-30', 2, 50);

INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5001, 1001, 'Configure AWS VPC', FALSE, 40.00);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5002, 1001, 'Migrate RDS Instance', FALSE, 60.50);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5003, 1002, 'Design Logo Assets', TRUE, 20.00);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5004, 1003, 'Market Research', FALSE, 80.00);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5005, 1004, 'Build Auth System', FALSE, 35.75);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date) VALUES (9001, 100, 5001, '2024-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date) VALUES (9002, 100, 5002, '2024-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date) VALUES (9003, 101, 5003, '2024-02-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date) VALUES (9004, 102, 5004, '2024-03-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date) VALUES (9005, 103, 5005, '2024-04-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN weekly_hours INTEGER;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN reporting_line_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN access_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN is_open_24_7 BOOLEAN;
ALTER TABLE office_locations ADD COLUMN total_desk_count INTEGER;
ALTER TABLE office_locations ADD COLUMN parking_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN hourly_cost_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_temporary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20)