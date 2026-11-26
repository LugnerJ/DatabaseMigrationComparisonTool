DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    status VARCHAR(50),
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_details(project_id),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_days INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO admin_user;
GRANT developer_role TO dev_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1, '2023-01-15');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1, '2022-06-01');
INSERT INTO project_details (title, status, deadline, priority_level) VALUES ('Database Migration', 'In Progress', '2024-12-31', 1);
INSERT INTO project_details (title, status, deadline, priority_level) VALUES ('UI Overhaul', 'Planned', '2025-06-01', 2);
INSERT INTO employee_projects (emp_id, project_id, hours_allocated) VALUES (1, 1, 120);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_days) VALUES (1, 'Schema design', TRUE, 5);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_days) VALUES (1, 'Data migration script', FALSE, 10);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_days) VALUES (1, 'Validation testing', FALSE, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_details ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_details ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_details ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_details ADD COLUMN objective TEXT;
ALTER TABLE employee_projects ADD COLUMN role_description VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN start_date DATE;
ALTER TABLE employee_projects ADD COLUMN end_date DATE;
ALTER TABLE employee_projects ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_info TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_capacity INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE project_details ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_details ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_details ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_details ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_details ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE employee_projects ADD COLUMN overtime_hours INTEGER DEFAULT 0;
ALTER TABLE employee_projects ADD COLUMN leave_days_taken INTEGER DEFAULT 0;
ALTER TABLE employee_projects ADD COLUMN remote_work_days INTEGER DEFAULT 0;
ALTER TABLE employee_projects ADD COLUMN equipment_issued TEXT;
ALTER TABLE employee_projects ADD COLUMN clearance_level INTEGER DEFAULT 1;