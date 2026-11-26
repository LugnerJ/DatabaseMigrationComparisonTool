DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_meta (
    meta_key TEXT PRIMARY KEY,
    meta_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code TEXT UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    head_count INTEGER DEFAULT 0
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 30000,
    is_active BOOLEAN DEFAULT TRUE,
    role_title TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO projects (project_name, dept_id) VALUES ('Database Migration', 1);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Base Tables');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN office_location TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN citizenship TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_provider TEXT;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE employees ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employees ADD COLUMN LinkedIn_url TEXT;
ALTER TABLE employees ADD COLUMN GitHub_url TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN university_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE employees ADD COLUMN daily_working_hours REAL;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_performance_score REAL;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN expected_revenue NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN risk_factor REAL;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN client_contact TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN milestone_date_one DATE;
ALTER TABLE projects ADD COLUMN milestone_date_two DATE;
ALTER TABLE projects ADD COLUMN milestone_date_three DATE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN Jira_board_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel TEXT;
ALTER TABLE projects ADD COLUMN testing_status TEXT;
ALTER TABLE projects ADD COLUMN deployment_frequency_target TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_group TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_dependency TEXT;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, project_tasks TO project_manager;
GRANT SELECT ON departments, employees, projects, project_members, project_tasks TO developer;
GRANT USAGE ON SCHEMA public TO project_manager, developer;
ALTER TABLE employees ALTER COLUMN first_name SET DEFAULT 'Unknown';
ALTER TABLE employees ALTER COLUMN last_name SET DEFAULT 'Unknown';
ALTER TABLE departments ALTER COLUMN dept_name SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN task_name SET DEFAULT 'No Name';
ALTER TABLE project_members ALTER COLUMN role_in_project SET DEFAULT 'Member';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Backlog';
ALTER TABLE company_meta ALTER COLUMN meta_value SET DEFAULT 'N/A';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN maintenance_mode SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT '2023-01-01';
ALTER TABLE projects ALTER COLUMN project_name SET DEFAULT 'Untitled Project';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_meta ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN office_floor SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN remote_work_status SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN bonus_eligibility SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN head_count SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN description SET DEFAULT 'No description';
ALTER TABLE projects ALTER COLUMN expected_revenue SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN risk_factor SET DEFAULT 0.0;
ALTER TABLE employees ALTER COLUMN internal_rank SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN security_clearance_level SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN daily_working_hours SET DEFAULT 8.0;
ALTER TABLE employees ALTER COLUMN last_performance_score SET DEFAULT 0.0;
ALTER TABLE projects ALTER COLUMN milestone_date_one SET DEFAULT '2025-01-01';
ALTER TABLE projects ALTER COLUMN milestone_date_two SET DEFAULT '2025-06-01';
ALTER TABLE projects ALTER COLUMN milestone_date_three SET DEFAULT '2025-12-31'