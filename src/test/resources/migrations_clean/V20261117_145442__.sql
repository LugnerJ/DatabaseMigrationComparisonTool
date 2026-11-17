DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE,
    internal_rating NUMERIC(3, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50),
    manager_emp_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    estimated_hours NUMERIC(10, 2),
    is_critical BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    is_private BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percentage INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN time_spent_actual NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN original_estimate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN skill_tag_1 VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_tag_2 VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE departments ADD COLUMN regional_director_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN accounting_ledger_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN facility_safety_level INTEGER;
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50)