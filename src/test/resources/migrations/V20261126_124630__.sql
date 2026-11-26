DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(150),
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE department_staff (
    staff_id INT PRIMARY KEY,
    employee_id INT,
    department_id INT,
    role_title VARCHAR(100),
    start_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    is_completed BOOLEAN,
    due_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT,
    task_id INT,
    assigned_date DATE,
    hours_allocated INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN current_office_floor INT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN manager_employee_id INT;
ALTER TABLE departments ADD COLUMN primary_software_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN daily_meeting_time TIME;
ALTER TABLE departments ADD COLUMN office_building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN weekly_report_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN requires_security_badge BOOLEAN;
ALTER TABLE departments ADD COLUMN max_occupancy INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN bug_severity_level INT;
ALTER TABLE project_tasks ADD COLUMN requires_qa_signoff BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(50);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON employees, departments, projects TO junior_developer;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM junior_developer;
GRANT SELECT ON employees, departments, projects TO junior_developer;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 72000.00);
INSERT INTO departments (department_id, dept_name, location_city, budget) VALUES (10, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, dept_name, location_city, budget) VALUES (20, 'Design', 'San Francisco', 250000.00);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (100, 'Migration Alpha', '2023-10-01', 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (101, 'Interface Overhaul', '2023-11-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed) VALUES (1001, 100, 'Database Schema Setup', 1, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed) VALUES (1002, 100, 'User Role Definition', 2, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, hours_allocated) VALUES (500, 2, 1001, '2023-10-02', 40);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, hours_allocated) VALUES (501, 2, 1002, '2023-10-15', 20);