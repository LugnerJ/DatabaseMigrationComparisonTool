DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(200),
    preferences JSON,
    last_login TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_staff TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON profiles TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON department_staff TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Design', 'Floor 2', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Floor 3', 300000.00);
INSERT INTO projects (project_name, deadline, priority, status) VALUES ('Cloud Migration', '2025-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, deadline, priority, status) VALUES ('UI Redesign', '2025-06-30', 2, 'Pending');
INSERT INTO projects (project_name, deadline, priority, status) VALUES ('Q4 Campaign', '2025-11-15', 3, 'Planned');
INSERT INTO profiles (user_id, bio, location) VALUES (1, 'System Administrator', 'Central Office');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE profiles ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE profiles ADD COLUMN social_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN region_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE profiles ADD COLUMN hobby_list TEXT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE profiles ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE users ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE profiles ADD COLUMN bio_length_check INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE profiles ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN comment_thread_id INTEGER;