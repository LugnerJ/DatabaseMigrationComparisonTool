DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_reader;

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id),
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    allocated_hours INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_points INTEGER,
    task_notes TEXT,
    created_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    hours_logged NUMERIC(10, 2),
    last_update TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_reader;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO company_departments (department_name, department_code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Project', 'IN_PROGRESS', 1);

UPDATE system_users SET login_count = login_count + 1 WHERE username = 'admin_user';
UPDATE company_departments SET budget = budget * 1.10 WHERE department_code = 'ENG';

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Project Manager');

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

INSERT INTO system_users (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_03', 'dev03@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_04', 'dev04@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_05', 'dev05@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_06', 'dev06@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_07', 'dev07@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_08', 'dev08@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_09', 'dev09@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_10', 'dev10@example.com');

INSERT INTO company_departments (department_name, department_code, budget) VALUES ('HR', 'HRM', 100000.00);
INSERT INTO company_departments (department_name, department_code, budget) VALUES ('Finance', 'FIN', 200000.00);
INSERT INTO company_departments (department_name, department_code, budget) VALUES ('Sales', 'SAL', 300000.00);
INSERT INTO company_departments (department_name, department_code, budget) VALUES ('Marketing', 'MKT', 150000.00);
INSERT INTO company_departments (department_name, department_code, budget) VALUES ('Legal', 'LEG', 80000.00);

INSERT INTO projects (project_name, status, priority) VALUES ('Q1 Audit', 'PLANNING', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Q1 Campaign', 'ACTIVE', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Q1 Hiring', 'ACTIVE', 3);
INSERT INTO projects (project_name, status, priority) VALUES ('Q1 Finance', 'ACTIVE', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Q1 Compliance', 'PENDING', 4);

UPDATE system_users SET is_active = FALSE WHERE username LIKE 'dev_user_0%';
UPDATE company_departments SET budget = budget + 5000 WHERE department_code IN ('HRM', 'FIN', 'SAL', 'MKT', 'LEG');
UPDATE projects SET status = 'COMPLETED' WHERE status = 'PLANNING';

ALTER TABLE system_users ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN participation_percentage INTEGER;
ALTER TABLE company_departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;