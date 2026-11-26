DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS service_user_report;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_report WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    department VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users_profiles(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INT NOT NULL,
    task_description TEXT,
    priority INT,
    status VARCHAR(20),
    estimated_hours INT,
    FOREIGN KEY (member_id) REFERENCES project_members(member_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_report;

ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN target_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_owner VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN access_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN social_security_id VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN complexity_score INT;
ALTER TABLE project_assignments ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_score INT;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INT;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage INT;

ALTER TABLE project_tasks ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN hardware_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN software_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12,2);

ALTER TABLE project_members ADD COLUMN security_group VARCHAR(50);
ALTER TABLE project_members ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN internal_rank INT;
ALTER TABLE project_members ADD COLUMN work_hours_week INT;

INSERT INTO projects (project_id, name, description, budget) VALUES (1, 'Alpha', 'Initial migration', 100000.00);
INSERT INTO users_profiles (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (member_id, task_description, status) VALUES (1, 'Setup Database', 'Completed');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initialize Schemas');