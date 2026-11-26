DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'ACTIVE'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE employee_skills (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    skill_name VARCHAR(100) NOT NULL,
    proficiency_level INTEGER
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocated_hours INTEGER
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER
);
CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    metadata_key VARCHAR(100),
    metadata_value VARCHAR(500)
);
CREATE TABLE department_stats (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    quarter INTEGER,
    year INTEGER,
    revenue_impact NUMERIC(15,2)
);
CREATE TABLE system_config (
    id SERIAL PRIMARY KEY,
    param_name VARCHAR(100),
    param_value VARCHAR(255)
);
CREATE TABLE contact_details (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100)
);
CREATE TABLE access_keys (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    secret_key VARCHAR(100)
);
CREATE TABLE training_programs (
    id SERIAL PRIMARY KEY,
    program_name VARCHAR(255),
    max_participants INTEGER
);
CREATE TABLE program_enrollments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    program_id INTEGER REFERENCES training_programs(id),
    completion_date DATE
);
CREATE TABLE resource_requests (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    requested_by INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_performed VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE employee_skills ADD COLUMN certification_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE contact_details ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE system_config ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE training_programs ADD COLUMN instructor_name VARCHAR(100);
ALTER TABLE program_enrollments ADD COLUMN score INTEGER;
ALTER TABLE resource_requests ADD COLUMN urgency_level INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN query_fragment TEXT;
ALTER TABLE employee_skills ADD COLUMN license_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE;
ALTER TABLE contact_details ADD COLUMN country VARCHAR(50);
ALTER TABLE system_config ADD COLUMN description TEXT;
ALTER TABLE training_programs ADD COLUMN cost_per_seat NUMERIC(10,2);
ALTER TABLE program_enrollments ADD COLUMN attendance_hours INTEGER;
ALTER TABLE resource_requests ADD COLUMN approved_by INTEGER;