DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code CHAR(5),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'NY001', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Marketing', 'CA002', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000.00);
INSERT INTO projects (project_id, project_name, department_id, start_date, priority) VALUES (5001, 'Alpha Migration', 1, '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, department_id, start_date, priority) VALUES (5002, 'Beta Launch', 2, '2023-06-01', 2);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1, 5001, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (2, 5002, 102, 'Coordinator');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (9001, 5001, 'Schema Design', 101, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status) VALUES (9002, 5002, 'Campaign Setup', 102, 'PENDING');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_level INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN leave_date TIMESTAMP;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count INT;
ALTER TABLE project_tasks ADD COLUMN creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_log_id INT;
ALTER TABLE employees ADD COLUMN certifications VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_tasks ADD COLUMN reporter_id INT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiencies VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency CHAR(3) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE projects ADD COLUMN completion_notes TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50)