DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_count INT DEFAULT 0,
    budget NUMERIC(15, 2),
    location_id INT REFERENCES office_locations(location_id)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INT REFERENCES departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    internal_rating INT DEFAULT 0
);

CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    industry VARCHAR(50),
    contact_person VARCHAR(100),
    priority_level INT DEFAULT 1,
    annual_revenue NUMERIC(18, 2),
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    client_id INT REFERENCES client_profiles(client_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_title VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES users(user_id),
    priority VARCHAR(10),
    estimated_hours NUMERIC(5, 1),
    deadline TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(50),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES users(user_id);
ALTER TABLE client_profiles ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(dept_id);
ALTER TABLE office_locations ADD COLUMN country_code VARCHAR(5);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

INSERT INTO office_locations (location_name, city, region, postal_code, country_code) 
VALUES ('Headquarters', 'Berlin', 'Europe', '10115', 'DE');

INSERT INTO departments (dept_name, dept_code, budget, location_id) 
VALUES ('Engineering', 'ENG', 5000000.00, 1);

INSERT INTO users (username, email, first_name, last_name, dept_id) 
VALUES ('admin_user', 'admin@corp.local', 'Admin', 'System', 1);

INSERT INTO client_profiles (company_name, industry, priority_level) 
VALUES ('Global Tech Corp', 'Technology', 5);

INSERT INTO projects (project_name, client_id, start_date, status, total_budget) 
VALUES ('Alpha Migration', 1, CURRENT_DATE, 'active', 150000.00);

INSERT INTO project_members (project_id, user_id, role_title) 
VALUES (1, 1, 'Project Lead');

INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, estimated_hours) 
VALUES (1, 'Initial Database Setup', 1, 'High', 40.0);

INSERT INTO audit_logs (event_name, performed_by, severity_level, details) 
VALUES ('Schema Initialization', 'admin_user', 'INFO', 'Created initial table structure and users.');

UPDATE users SET internal_rating = 10 WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 10 WHERE project_name = 'Alpha Migration';
UPDATE client_profiles SET notes = 'Primary corporate client.' WHERE company_name = 'Global Tech Corp';
UPDATE office_locations SET country_code = 'DE' WHERE city = 'Berlin';
UPDATE departments SET head_count = 1 WHERE dept_code = 'ENG';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE audit_logs ALTER COLUMN event_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 'Medium';
ALTER TABLE project_members ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;

COMMIT;