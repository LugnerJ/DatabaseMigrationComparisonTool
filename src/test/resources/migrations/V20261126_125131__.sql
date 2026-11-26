DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    years_of_service INTEGER,
    performance_rating INTEGER,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(10),
    dept_id INTEGER REFERENCES departments(dept_id),
    budget_allocated NUMERIC(15, 2),
    completion_percentage INTEGER,
    tags TEXT[],
    is_internal BOOLEAN,
    project_lead_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_date DATE,
    contribution_score INTEGER,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20),
    complexity_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_overdue BOOLEAN DEFAULT FALSE,
    task_description TEXT,
    priority_order INTEGER,
    dependency_task_id INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-06-15', 92000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, priority, dept_id) VALUES (5001, 'Cloud Migration', '2023-01-01', 'High', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status) VALUES (5001, 'Setup VPC', 101, '2023-02-01', 'Complete');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN profit_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN meeting_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE employees ADD COLUMN start_time_preference TIME;
ALTER TABLE projects ADD COLUMN is_sensitive BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE employees ADD COLUMN end_time_preference TIME;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50)