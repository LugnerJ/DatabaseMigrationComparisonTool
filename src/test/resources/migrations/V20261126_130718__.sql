DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(500),
    department_code INTEGER,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status_code VARCHAR(50),
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country_code CHAR(2);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE users ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE tasks ADD COLUMN log_entry TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN vacation_days_used INTEGER;
ALTER TABLE project_members ADD COLUMN access_rights_bitmask INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN clearance_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO tasks (title, project_id) VALUES ('Initial Schema Setup', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');