DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(50),
    office_phone VARCHAR(20)
);

CREATE TABLE department_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    dept_id INT REFERENCES departments(dept_id),
    assigned_date DATE,
    role_priority INT
);

CREATE TABLE employee_roles (
    role_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    access_level INT,
    approved_by VARCHAR(100),
    last_review_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    project_name VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    total_budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_rank INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_allocated INT,
    priority_level VARCHAR(20),
    milestone_name VARCHAR(100),
    complexity_score INT,
    review_status VARCHAR(50),
    feedback_notes TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_id INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN has_meeting_room BOOLEAN;
ALTER TABLE departments ADD COLUMN max_capacity INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN regional_headquarter VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_officer VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);

INSERT INTO departments (dept_id, dept_name, budget, location, manager_name, internal_code) VALUES (1, 'Engineering', 500000.00, 'North Wing', 'Alice Smith', 'ENG-01');
INSERT INTO departments (dept_id, dept_name, budget, location, manager_name, internal_code) VALUES (2, 'Marketing', 250000.00, 'South Wing', 'Bob Jones', 'MKT-02');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Software Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 95000, 'DevOps Engineer');
INSERT INTO projects (project_id, project_code, project_name, status, priority_rank) VALUES (5001, 'PRJ-ALPHA', 'Cloud Migration', 'In Progress', 1);
INSERT INTO project_tasks (task_id, project_id, emp_id, task_description, priority_level) VALUES (9001, 5001, 101, 'Database Schema Refactor', 'High');
INSERT INTO project_tasks (task_id, project_id, emp_id, task_description, priority_level) VALUES (9002, 5001, 102, 'Network Config', 'Medium');