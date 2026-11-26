DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000);

INSERT INTO projects (project_id, project_name, start_date, deadline, manager_id, status) VALUES (500, 'Database Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours) VALUES (1001, 500, 102, 'Schema Design', 1, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours) VALUES (1002, 500, 102, 'Data Migration Scripting', 1, 80);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours) VALUES (1003, 500, 102, 'Validation Testing', 2, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(150);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN preferred_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN annual_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN social_media_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_communication_tool VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_token_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN room_access_privileges TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;