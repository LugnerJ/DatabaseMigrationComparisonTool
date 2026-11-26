DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(150),
    location VARCHAR(150),
    manager_id INTEGER,
    budget_code VARCHAR(50)
);
CREATE TABLE department_members (
    member_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    joined_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    assignment_date DATE
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON department_members TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_01;
GRANT SELECT ON employees TO application_user_02;
GRANT SELECT ON departments TO application_user_02;
GRANT SELECT ON projects TO application_user_02;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN rate_per_hour NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN expense_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
INSERT INTO employees (employee_id, first_name, last_name, email) VALUES (1, 'Admin', 'User', 'admin@corp.com');
INSERT INTO departments (department_id, department_name) VALUES (100, 'Engineering');
INSERT INTO projects (project_id, project_name, department_id) VALUES (10, 'Cloud Migration', 100);
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (500, 10, 'Database Setup');
INSERT INTO project_assignments (assignment_id, task_id, employee_id) VALUES (9000, 500, 1);