DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    office_location VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    internal_phone_extension INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active',
    hire_date DATE,
    salary_grade INTEGER,
    security_level INTEGER DEFAULT 1
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    bio TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50),
    years_of_experience INTEGER,
    highest_degree VARCHAR(100),
    languages_spoken VARCHAR(255),
    remote_work_allowed BOOLEAN DEFAULT FALSE,
    office_desk_number VARCHAR(20),
    parking_permit_id VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    client_name VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255),
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO departments (name, code, budget, head_of_department) VALUES ('Engineering', 'ENG', 500000.00, 'Jane Smith');
INSERT INTO departments (name, code, budget, head_of_department) VALUES ('Human Resources', 'HR', 100000.00, 'John Doe');

INSERT INTO users (username, email, full_name, department_id, role) VALUES ('jdoe', 'jdoe@corp.com', 'John Doe', 2, 'manager');
INSERT INTO users (username, email, full_name, department_id, role) VALUES ('asmith', 'asmith@corp.com', 'Alice Smith', 1, 'engineer');

INSERT INTO projects (project_name, client_name, budget_allocated, project_manager_id, status) VALUES ('Migration Project', 'Global Tech', 250000.00, 1, 'In-Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 2, 40.5);

UPDATE users SET last_updated_at = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET version_number = 2 WHERE id = 1;
UPDATE project_tasks SET completion_percentage = 50 WHERE id = 1;

DELETE FROM task_comments WHERE id < 0;
DELETE FROM project_assignments WHERE id < 0;

ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(20);