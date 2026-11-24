DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    headcount INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    role VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    zip_code VARCHAR(20),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    internal_notes TEXT,
    tags VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    access_level VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_capacity INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    created_by INTEGER REFERENCES user_profiles(user_id),
    completion_percentage INTEGER DEFAULT 0,
    dependency_task_id INTEGER,
    estimated_effort INTEGER,
    category VARCHAR(100),
    is_urgent BOOLEAN DEFAULT FALSE,
    reviewed_by INTEGER REFERENCES user_profiles(user_id),
    resolution_details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

ALTER TABLE departments ADD COLUMN internal_code_prefix VARCHAR(5);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;

INSERT INTO departments (name, code, manager_name) VALUES ('Engineering', 'ENG', 'Alice Smith');
INSERT INTO departments (name, code, manager_name) VALUES ('Sales', 'SLS', 'Bob Jones');

INSERT INTO user_profiles (username, email, first_name, last_name, department_id, role) 
VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1, 'Manager');

INSERT INTO projects (name, status, priority, owner_id, department_id) 
VALUES ('Migration Project', 'Active', 1, 1, 1);

INSERT INTO project_tasks (project_id, title, status, assigned_to) 
VALUES (1, 'Initial Setup', 'Pending', 1);

INSERT INTO project_members (project_id, user_id, role_in_project) 
VALUES (1, 1, 'Lead Developer');

UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE user_profiles SET role = 'Director' WHERE username = 'asmith';
UPDATE departments SET headcount = 1 WHERE code = 'ENG';
UPDATE project_tasks SET completion_percentage = 100 WHERE title = 'Initial Setup';
UPDATE projects SET estimated_hours = 500 WHERE name = 'Migration Project';

DELETE FROM project_tasks WHERE status = 'Archived';
DELETE FROM project_members WHERE access_level = 'Guest';
DELETE FROM projects WHERE status = 'Cancelled';
DELETE FROM user_profiles WHERE username = 'temp_user';

SELECT * FROM departments;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;

COMMENT ON TABLE departments IS 'Stores organizational unit information';
COMMENT ON TABLE user_profiles IS 'Stores user metadata and role mapping';
COMMENT ON TABLE projects IS 'Stores high level project details';
COMMENT ON TABLE project_tasks IS 'Stores granular task tracking';

INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('IT', 'ITM');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');