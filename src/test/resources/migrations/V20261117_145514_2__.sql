DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS junior_dev;

CREATE TABLE system_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255),
    office_location VARCHAR(100)
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES system_departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_joined DATE,
    account_status VARCHAR(20),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    salary_grade INTEGER,
    security_clearance_level INTEGER,
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    priority_level INTEGER,
    project_status VARCHAR(50),
    description TEXT,
    allocated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    reviewer_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    task_priority VARCHAR(20),
    task_complexity_score INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    is_primary_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_admin;

GRANT SELECT ON system_departments TO junior_dev;
GRANT SELECT ON users_profiles TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;

ALTER TABLE users_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN configuration_string TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost DECIMAL(12,2);
ALTER TABLE system_departments ADD COLUMN organizational_unit_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE users_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_category VARCHAR(50);
ALTER TABLE system_departments ADD COLUMN fiscal_year_start DATE;

INSERT INTO system_departments (department_name, department_code, budget_allocation) VALUES ('Engineering', 'ENG01', 500000.00);
INSERT INTO system_departments (department_name, department_code, budget_allocation) VALUES ('Human Resources', 'HR01', 100000.00);
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('admin_user', 'admin@corp.local', 1, 'John', 'Doe');
INSERT INTO projects (project_name, project_code, owner_id) VALUES ('Core Migration', 'PROJ_001', 1);
INSERT INTO project_tasks (project_id, task_name, task_priority) VALUES (1, 'Initial Database Schema', 'HIGH');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting migration scripts.');