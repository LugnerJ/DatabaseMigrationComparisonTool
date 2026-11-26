DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description VARCHAR(255),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(200),
    priority INT,
    deadline DATE,
    completed BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN assigned_employee_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;

ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);

ALTER TABLE project_members ADD COLUMN reporting_line_id INT;
ALTER TABLE project_members ADD COLUMN authorization_level INT;
ALTER TABLE project_members ADD COLUMN skill_set_primary VARCHAR(200);
ALTER TABLE project_members ADD COLUMN daily_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN work_hours_allocation INT;

ALTER TABLE employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE projects RENAME COLUMN documentation_link TO project_wiki;
ALTER TABLE project_tasks RENAME COLUMN complexity_score TO task_difficulty;
ALTER TABLE departments RENAME COLUMN floor_number TO office_floor;
ALTER TABLE project_members RENAME COLUMN skill_set_primary TO primary_competency;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN budget TYPE NUMERIC(18, 2);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Admin', 'User', 'admin@corp.com', '2023-01-01', 90000.00);
INSERT INTO departments (department_code, department_name, location_city) VALUES ('IT', 'Information Tech', 'New York');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (101, 'Migration Alpha', '2024-01-01', '2024-12-31', 500000.00, 'active');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline, completed) VALUES (1001, 101, 'Setup DB', 1, '2024-02-01', TRUE);
INSERT INTO project_members (membership_id, project_id, employee_id, role_description, join_date) VALUES (500, 101, 1, 'Lead', '2024-01-01');

ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE project_members ADD COLUMN performance_review_notes TEXT;

ALTER TABLE employees ALTER COLUMN legal_middle_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_wiki SET DATA TYPE TEXT;
ALTER TABLE project_tasks ALTER COLUMN task_difficulty SET DATA TYPE SMALLINT;
ALTER TABLE departments ALTER COLUMN office_floor SET DATA TYPE SMALLINT;
ALTER TABLE project_members ALTER COLUMN primary_competency SET DATA TYPE VARCHAR(300);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_reviewed_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INT;
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN access_granted_at TIMESTAMP;