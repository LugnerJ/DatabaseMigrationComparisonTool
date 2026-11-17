DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    location VARCHAR(200),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 75000);
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Migration Alpha', 'Active', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema design', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_start TIME;
ALTER TABLE employees ADD COLUMN shift_end TIME;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged_total INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN management_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN access_key_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN pnl_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;