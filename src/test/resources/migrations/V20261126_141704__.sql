DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(id),
    budget NUMERIC(18, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(id),
    tags TEXT[],
    meta_data JSON
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    notes TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    version INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 'Manager', 95000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Developer', 85000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Engineering', 'Building A', 1, 500000.00);
INSERT INTO projects (name, description, dept_id, status, priority_level) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, status) VALUES (1, 'Setup VPC', 2, 'In Progress');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_provider_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_summary INTERVAL;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN re_opened_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN language_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_path TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);