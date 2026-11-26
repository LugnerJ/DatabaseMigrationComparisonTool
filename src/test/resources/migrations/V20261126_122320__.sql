DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    phone_number TEXT
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    joined_date DATE,
    status TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status TEXT,
    complexity_score INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    allocation_percentage NUMERIC(5, 2),
    assignment_type TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON team_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE projects ADD COLUMN deployment_frequency TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN priority_label TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN facility_manager TEXT;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN primary_language TEXT;
ALTER TABLE team_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE team_members ADD COLUMN training_completed BOOLEAN;
ALTER TABLE team_members ADD COLUMN emergency_access_granted BOOLEAN;
ALTER TABLE team_members ADD COLUMN last_review_date DATE;
ALTER TABLE team_members ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (500, 'Cloud Migration', 101);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to) VALUES (1001, 500, 'Define Architecture', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Starting phase one', 101);