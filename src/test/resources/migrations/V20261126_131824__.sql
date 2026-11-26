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
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_type TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    status TEXT
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (department_id, name, location) VALUES (2, 'Marketing', 'San Francisco');
INSERT INTO departments (department_id, name, location) VALUES (3, 'HR', 'Chicago');

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 95000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (101, 'Alpha', '2023-01-01', '2023-12-31', 500000.00, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (102, 'Beta', '2023-06-01', '2024-06-01', 250000.00, 1);

INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (1, 101, 'Setup environment', 'Infrastructure setup', 1, 'Completed');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (2, 101, 'Database design', 'Create schema', 2, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (3, 102, 'Market analysis', 'Identify trends', 1, 'Not Started');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (4, 102, 'Draft campaign', 'Create content', 3, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (5, 101, 'Deployment', 'Release to prod', 1, 'Not Started');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (6, 102, 'Review data', 'Audit metrics', 2, 'Not Started');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status) VALUES (7, 101, 'Documentation', 'Final report', 3, 'Not Started');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN state TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_members ADD COLUMN assigned_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN suffix TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN currency TEXT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval TEXT;
ALTER TABLE departments ADD COLUMN website TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN target_audience TEXT;
ALTER TABLE projects ADD COLUMN launch_phase TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE departments ADD COLUMN project_count INTEGER;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE employees ADD COLUMN employment_type TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_status TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN approved_by_manager BOOLEAN;
ALTER TABLE employees ADD COLUMN gender TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE projects ADD COLUMN maintenance_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN urgency_level TEXT;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN current_milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN remote_access_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN modified_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE employees ADD COLUMN home_phone TEXT;
ALTER TABLE employees ADD COLUMN LinkedIn_url TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE projects ADD COLUMN is_internal_project BOOLEAN;
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rate_per_hour NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN client_billing_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line TEXT;
ALTER TABLE departments ADD COLUMN operational_status TEXT;
ALTER TABLE departments ADD COLUMN fiscal_quarter_target NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken TEXT;
ALTER TABLE employees ADD COLUMN education_degree TEXT;
ALTER TABLE projects ADD COLUMN software_stack TEXT;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN implementation_notes TEXT