DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2),
    birth_date DATE,
    ssn VARCHAR(20),
    emergency_contact VARCHAR(255)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    head_of_department INT,
    established_date DATE,
    department_code VARCHAR(10)
);
CREATE TABLE department_employees (
    assignment_id INT PRIMARY KEY,
    department_id INT,
    employee_id INT,
    role_description TEXT,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    manager_id INT,
    description TEXT,
    priority INT,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    assigned_to INT,
    due_date DATE,
    is_completed BOOLEAN,
    estimated_hours INT,
    actual_hours INT,
    priority_level INT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_name VARCHAR(100),
    allocation_percentage INT,
    start_date DATE,
    end_date DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON employees TO application_viewer;
GRANT SELECT ON departments TO application_viewer;
GRANT SELECT ON department_employees TO application_viewer;
GRANT SELECT ON projects TO application_viewer;
GRANT SELECT ON project_tasks TO application_viewer;
GRANT SELECT ON project_assignments TO application_viewer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_requirement VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN clearance_level INT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE project_assignments ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN clearance_type VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN supervisor_id INT;
ALTER TABLE department_employees ADD COLUMN office_desk_id VARCHAR(50);
ALTER TABLE department_employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE department_employees ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE department_employees ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN employee_id TO staff_id;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN department_id TO dept_id;
ALTER TABLE projects RENAME TO initiative_list;
ALTER TABLE initiative_list RENAME COLUMN project_id TO initiative_id;
ALTER TABLE project_tasks RENAME TO task_queue;
ALTER TABLE task_queue RENAME COLUMN task_id TO queue_id;
ALTER TABLE project_assignments RENAME TO assignment_log;
ALTER TABLE assignment_log RENAME COLUMN assignment_id TO log_id;
ALTER TABLE department_employees RENAME TO staff_department_mapping;
ALTER TABLE staff_department_mapping RENAME COLUMN assignment_id TO mapping_id;