DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    total_budget INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    priority_level VARCHAR(20),
    notes TEXT,
    created_by VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice Smith');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, 'Bob Jones');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2023-01-01', 85000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Roe', 'jroe@corp.com', 1, '2023-02-15', 92000, 'Active');
INSERT INTO projects VALUES (1001, 'Migration Project', '2024-01-01', '2024-12-31', 1, 101, 100000, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level, notes) VALUES (1001, 'Database Schema Setup', 101, '2024-02-01', 40, 'High', 'Initial setup');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level, notes) VALUES (1001, 'Auth Module', 102, '2024-03-01', 60, 'Medium', 'Use standard roles');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level, notes) VALUES (1001, 'Cleanup Scripts', 101, '2024-04-01', 20, 'Low', 'Verify permissions');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_lead BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN dev_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN qas_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN prod_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN jira_ticket_url TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN definition_of_done BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE departments ADD COLUMN team_capacity_percent INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN remaining_estimate INTEGER;
ALTER TABLE projects ADD COLUMN deployment_schedule TEXT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);