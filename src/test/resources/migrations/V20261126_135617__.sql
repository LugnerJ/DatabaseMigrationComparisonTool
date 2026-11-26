DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_user;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    user_meta_data TEXT
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location_code VARCHAR(10)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    dept_id INT REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    hired_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INT,
    status_code VARCHAR(20),
    assigned_to INT REFERENCES users(user_id)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    contribution_percentage INT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_staff TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO application_svc;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON department_staff TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_memberships TO reporting_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Marketing', 'MKT-01');
INSERT INTO departments (dept_name, location_code) VALUES ('HR', 'HR-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Sales', 'SAL-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Finance', 'FIN-01');
INSERT INTO projects (project_name, budget) VALUES ('Data Migration', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Cloud Infra', 75000.00);
INSERT INTO project_tasks (task_title, priority) VALUES ('Init Schema', 1);
INSERT INTO project_tasks (task_title, priority) VALUES ('Security Audit', 2);
INSERT INTO project_tasks (task_title, priority) VALUES ('User Load', 3);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE department_staff ADD COLUMN reports_to INT;
ALTER TABLE department_staff ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_memberships ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE department_staff ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE users ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN wiki_link TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_memberships ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE project_memberships ADD COLUMN work_hours_allocated INT;
ALTER TABLE department_staff ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_memberships ADD COLUMN notes TEXT;
ALTER TABLE department_staff ADD COLUMN vacation_days_balance INT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_memberships ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN password_reset_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_memberships ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE department_staff ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;