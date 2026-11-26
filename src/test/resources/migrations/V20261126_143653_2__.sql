DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 2);
INSERT INTO tasks (task_id, project_id, description, priority, estimated_hours, assigned_to) VALUES (1, 1, 'Set up server infrastructure', 1, 40, 1);
INSERT INTO tasks (task_id, project_id, description, priority, estimated_hours, assigned_to) VALUES (2, 1, 'Configure security groups', 2, 20, 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, is_active) VALUES (1, 1, 1, 'Lead Developer', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, is_active) VALUES (2, 1, 2, 'Project Manager', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(30);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ADD CONSTRAINT employees_salary_min CHECK (salary > 0);
ALTER TABLE projects ADD CONSTRAINT projects_dates CHECK (end_date >= start_date);
ALTER TABLE tasks ADD CONSTRAINT tasks_priority_range CHECK (priority BETWEEN 1 AND 5);
ALTER TABLE departments ADD CONSTRAINT budget_positive CHECK (budget >= 0);
ALTER TABLE employees ADD CONSTRAINT email_format CHECK (email LIKE '%@%');
ALTER TABLE project_assignments ADD CONSTRAINT assignment_date_check CHECK (end_date >= start_date);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_office BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN hr_contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN contribution_percentage INTEGER DEFAULT 100;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead_role BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_balance INTEGER DEFAULT 20;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN branch_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN revenue_stream VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes_on_performance TEXT;
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN board_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN issue_tracking_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_priority INTEGER;