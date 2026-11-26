DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER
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

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 'Developer');
INSERT INTO projects (name, start_date, manager_id, status, description) VALUES ('Cloud Migration', '2023-06-01', 1, 'active', 'Migrate all servers to cloud');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 2, '2023-07-01', 40);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE departments ADD COLUMN department_code TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN internal_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN site_manager_name TEXT;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_id TEXT;
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN tax_id TEXT;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone TEXT;
ALTER TABLE departments ADD COLUMN security_level TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE project_tasks ADD COLUMN task_metadata TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_label TEXT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;