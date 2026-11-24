DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS dev_user_01;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    internal_code VARCHAR(20)
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    registration_date DATE DEFAULT CURRENT_DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    lead_user_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned',
    description TEXT,
    version_number VARCHAR(20),
    project_management_security_management_id VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    deadline TIMESTAMP,
    priority_label VARCHAR(20)
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT developer_role TO dev_user_01;

INSERT INTO departments (department_id, department_name, internal_code) VALUES (1, 'Engineering', 'ENG-01');
INSERT INTO users (user_id, username, email) VALUES (101, 'john_doe', 'john@example.com');
INSERT INTO projects (project_id, project_name, project_management_security_management_id) VALUES (5001, 'Alpha', 'PROJ-MGMT-SEC-MGMT-01');

UPDATE projects SET project_management_security_management_id = 'PROJ-MGMT-SEC-MGMT-01' WHERE project_id = 5001;