DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    deadline DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

GRANT SELECT ON TABLE departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO developer_role;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_role;

GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_history TEXT;
ALTER TABLE employees ADD COLUMN social_security_token VARCHAR(255);

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;

ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_notes TEXT;
ALTER TABLE tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_audit TEXT;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN performance_metrics TEXT;
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN infrastructure_needs TEXT;

ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN project_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;