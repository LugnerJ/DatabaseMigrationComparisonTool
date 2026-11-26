DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(20, 2),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE department_staff (
    staff_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_date DATE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority_level INT,
    dept_id INT REFERENCES departments(dept_id),
    total_estimated_hours INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    contribution_percentage INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    complexity_score INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON department_staff TO project_manager;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;

ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN remarks TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_code VARCHAR(50);

ALTER TABLE department_staff ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN access_key VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN supervisor_id INT REFERENCES employees(employee_id);
ALTER TABLE department_staff ADD COLUMN bonus_tier INT;
ALTER TABLE department_staff ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN training_status VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN last_review_date DATE;

ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN allergies TEXT;
ALTER TABLE employee_profiles ADD COLUMN dietary_preferences TEXT;

ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_vision TEXT;