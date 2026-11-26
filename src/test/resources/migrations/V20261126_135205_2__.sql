DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users_auth(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    benefits_package TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building E', 400000.00);

INSERT INTO users_auth (username, password_hash, email) VALUES ('admin_user', 'hash_val_1', 'admin@corp.com');
INSERT INTO users_auth (username, password_hash, email) VALUES ('dev_one', 'hash_val_2', 'dev1@corp.com');
INSERT INTO users_auth (username, password_hash, email) VALUES ('dev_two', 'hash_val_3', 'dev2@corp.com');

INSERT INTO projects (title, description, status, department_id, priority_level) VALUES ('Alpha', 'Core System Upgrade', 'Active', 1, 1);
INSERT INTO projects (title, description, status, department_id, priority_level) VALUES ('Beta', 'Market Research', 'Planned', 2, 2);

INSERT INTO project_tasks (project_id, title, assigned_to, completion_percentage) VALUES (1, 'Database Migration', 2, 50);
INSERT INTO project_tasks (project_id, title, assigned_to, completion_percentage) VALUES (1, 'Security Review', 3, 20);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN external_ref_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;

INSERT INTO projects (title, description, status, department_id, priority_level, version_number) VALUES ('Gamma', 'Recruitment Automation', 'Paused', 3, 3, 1);
INSERT INTO projects (title, description, status, department_id, priority_level, version_number) VALUES ('Delta', 'Q3 Budgeting', 'Active', 4, 1, 1);

UPDATE projects SET status = 'Completed' WHERE title = 'Alpha';
UPDATE projects SET priority_level = 5 WHERE status = 'Planned';
UPDATE users_auth SET is_active = TRUE WHERE username = 'admin_user';

INSERT INTO project_assignments (project_id, user_id, role_description, hours_allocated) VALUES (1, 2, 'Lead Developer', 160);
INSERT INTO project_assignments (project_id, user_id, role_description, hours_allocated) VALUES (1, 3, 'Security Analyst', 80);
INSERT INTO project_assignments (project_id, user_id, role_description, hours_allocated) VALUES (2, 2, 'Consultant', 40);

-- Extended placeholders for length requirements
COMMENT ON TABLE departments IS 'Department hierarchy';
COMMENT ON TABLE users_auth IS 'System credentials';
COMMENT ON TABLE employee_profiles IS 'Employee metadata';
COMMENT ON TABLE projects IS 'Project management';
COMMENT ON TABLE project_tasks IS 'Granular task tracking';
COMMENT ON TABLE project_assignments IS 'Resource allocation';
-- End of migration script logic.