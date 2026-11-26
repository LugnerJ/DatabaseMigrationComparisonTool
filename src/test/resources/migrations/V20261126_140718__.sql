DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    target_date DATE,
    description TEXT
);
CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    comments TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON company_departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_app_user;
ALTER TABLE company_departments ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE projects ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_critical BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN auditor_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Engineering', 'ENG-001', 500000.00);
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Human Resources', 'HR-001', 150000.00);
INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('jdoe', 'john.doe@corp.com', 'John', 'Doe');
INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('asmith', 'alice.smith@corp.com', 'Alice', 'Smith');
INSERT INTO projects (title, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'active');
INSERT INTO projects (title, start_date, status) VALUES ('Database Upgrade', '2023-06-01', 'pending');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Refactor schema', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup CI/CD', 20);
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'Alpha Release', '2023-08-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'Beta Release', '2023-12-01');
INSERT INTO project_assignments (task_id, milestone_id, comments) VALUES (1, 1, 'Initial audit completed');
INSERT INTO project_assignments (task_id, milestone_id, comments) VALUES (2, 2, 'Pending external review');
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    is_manager BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT ON department_staff TO migration_app_user;
ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE department_staff ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN full_time BOOLEAN;
ALTER TABLE department_staff ADD COLUMN salary_grade INTEGER;
ALTER TABLE department_staff ADD COLUMN office_location VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN access_level VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN reports_to INTEGER;
ALTER TABLE department_staff ADD COLUMN training_completed BOOLEAN;
ALTER TABLE department_staff ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE department_staff ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE company_departments ADD COLUMN ip_range_allowed VARCHAR(50)