DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_region VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deadline DATE,
    effort_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN primary_stakeholder VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_stakeholder VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN functional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE departments ADD COLUMN city VARCHAR(100);
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN expected_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;