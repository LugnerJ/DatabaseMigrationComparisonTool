DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS global_settings;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    country_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(20) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    dept_id INTEGER REFERENCES company_departments(dept_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked NUMERIC(6, 2),
    assignment_date DATE
);

CREATE TABLE global_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT NOT NULL,
    category VARCHAR(50)
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT ON office_locations TO app_user;
GRANT SELECT ON company_departments TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO office_locations (name, address, country_code) VALUES ('Headquarters', '123 Tech Lane', 'US');
INSERT INTO office_locations (name, address, country_code) VALUES ('Berlin Office', '456 Code Strasse', 'DE');
INSERT INTO office_locations (name, address, country_code) VALUES ('Tokyo Hub', '789 Sakura Blvd', 'JP');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Product', 'PROD');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Design', 'DSN');
INSERT INTO global_settings (setting_key, setting_value, category) VALUES ('max_projects', '50', 'limits');
INSERT INTO global_settings (setting_key, setting_value, category) VALUES ('currency', 'USD', 'localization');
INSERT INTO global_settings (setting_key, setting_value, category) VALUES ('timeout_seconds', '300', 'network');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN weight_factor NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE global_settings ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255)[];
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN budget_center_code VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contribution_percentage NUMERIC(5, 2);
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT[];