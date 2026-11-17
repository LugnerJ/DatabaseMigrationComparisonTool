DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');

INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Charlie', 'Davis', 'charlie@company.com', 3, 90000.00);

INSERT INTO projects (name, description, budget, status) 
VALUES ('Apollo', 'Cloud migration project', 500000.00, 'active');
INSERT INTO projects (name, description, budget, status) 
VALUES ('Zeus', 'Internal dashboard rewrite', 250000.00, 'in-progress');

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to)
VALUES (1, 'Setup CI/CD', 'Configure GitHub Actions', 1, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to)
VALUES (1, 'Database Migration', 'Migrate production data', 2, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to)
VALUES (2, 'Design UI', 'Create wireframes', 1, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_launch_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE project_tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE departments ADD COLUMN internet_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN seating_layout VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN last_comment_date TIMESTAMP WITH TIME ZONE;