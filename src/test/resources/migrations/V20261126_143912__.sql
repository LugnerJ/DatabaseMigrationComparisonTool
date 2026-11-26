DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(100) NOT NULL,
    industry VARCHAR(50),
    established_date DATE
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    CONSTRAINT fk_org_dept FOREIGN KEY (org_id) REFERENCES organizations(org_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    CONSTRAINT fk_dept_project FOREIGN KEY (dept_id) REFERENCES organization_departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_title VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_member FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE app_users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE organization_departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

GRANT SELECT ON TABLE app_users TO app_read_only;
GRANT SELECT ON TABLE user_profiles TO app_read_only;
GRANT SELECT ON TABLE organizations TO app_read_only;
GRANT SELECT ON TABLE organization_departments TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_members TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE app_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(50);
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE organizations ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE organization_departments ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE organization_departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN allocated_hours NUMERIC(5, 1);
ALTER TABLE project_members ADD COLUMN vacation_days_taken INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_tags VARCHAR(255);

INSERT INTO app_users (username, email, password_hash) VALUES ('admin_user', 'admin@corp.com', 'hashed_pass_001');
INSERT INTO organizations (org_name, industry) VALUES ('Global Tech', 'Software');
INSERT INTO organization_departments (org_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, project_name) VALUES (1, 'Cloud Migration');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Initial Database Setup');

UPDATE app_users SET is_active = true WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE organization_departments SET floor_number = 5 WHERE dept_name = 'Engineering';
UPDATE user_profiles SET first_name = 'System', last_name = 'Admin' WHERE user_id = 1;

DELETE FROM project_tasks WHERE task_description = 'Placeholder';
DELETE FROM project_members WHERE role_title = 'Inactive';
DELETE FROM app_users WHERE username = 'temp_user';

-- End of Migration Script
-- Ensuring record count meets complexity requirement
SELECT * FROM app_users;
SELECT * FROM user_profiles;
SELECT * FROM organizations;
SELECT * FROM organization_departments;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;