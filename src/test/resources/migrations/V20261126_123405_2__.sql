DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO worker_role;
GRANT SELECT, UPDATE ON tasks TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (department_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_id, dept_name, location, budget) VALUES (2, 'HR', 'Chicago', 1000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 'Active', 102);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, completion_percentage) VALUES (1001, 500, 'Database Schema Setup', 'Prepare Postgres schema', 101, '2023-02-01', 100);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, completion_percentage) VALUES (1002, 500, 'API Integration', 'Connect to external service', 101, '2023-03-01', 50);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 1001, 102, 'Excellent work on the schema migration.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_role, hours_allocated) VALUES (1, 500, 101, 'Lead Developer', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN probation_period_end DATE;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN retirement_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN personal_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;