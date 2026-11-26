DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    manager_id INTEGER
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(255),
    hire_date DATE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_member_user;
GRANT SELECT, UPDATE ON tasks TO team_member_user;
GRANT SELECT, INSERT ON task_comments TO team_member_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE team_members ADD COLUMN is_part_time BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE team_members ADD COLUMN skills TEXT[];
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(100);
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(255);
ALTER TABLE users ADD COLUMN access_level INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN completion_criteria TEXT;