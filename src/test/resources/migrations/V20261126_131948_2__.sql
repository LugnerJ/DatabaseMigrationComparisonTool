DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(150),
    location_city VARCHAR(100),
    office_floor INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 72000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (4, 'Diana', 'Prince', 'diana@example.com', '2022-07-19', 88000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (5, 'Edward', 'Norton', 'edward@example.com', '2023-01-10', 65000);
INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (101, 'Cloud Migration', 500000, '2024-01-01', 'Active');
INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (102, 'Data Warehouse', 750000, '2024-02-15', 'Planning');
INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (103, 'Security Audit', 300000, '2024-03-01', 'Active');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, estimated_hours, actual_hours, completion_percentage) VALUES (1, 101, 1, 'Analyze Infrastructure', 1, 40, 35, 100);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, estimated_hours, actual_hours, completion_percentage) VALUES (2, 101, 2, 'Setup VPC', 2, 80, 70, 90);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, estimated_hours, actual_hours, completion_percentage) VALUES (3, 102, 3, 'Schema Design', 1, 120, 100, 80);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, estimated_hours, actual_hours, completion_percentage) VALUES (4, 102, 4, 'ETL Development', 2, 200, 50, 25);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, estimated_hours, actual_hours, completion_percentage) VALUES (5, 103, 5, 'Penetration Testing', 3, 60, 10, 15);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(150);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE project_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_factor INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set_description TEXT;
ALTER TABLE project_departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE project_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE project_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN substitution_allowed BOOLEAN;
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);