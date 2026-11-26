DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255),
    joined_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON user_profiles TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO employee_role;

GRANT employee_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');

INSERT INTO user_profiles (username, email, department_id, full_name) VALUES ('alice_eng', 'alice@company.com', 1, 'Alice Engineering');
INSERT INTO user_profiles (username, email, department_id, full_name) VALUES ('bob_hr', 'bob@company.com', 2, 'Bob HR');
INSERT INTO user_profiles (username, email, department_id, full_name) VALUES ('charlie_mkt', 'charlie@company.com', 3, 'Charlie Marketing');
INSERT INTO user_profiles (username, email, department_id, full_name) VALUES ('david_ops', 'david@company.com', 4, 'David Ops');
INSERT INTO user_profiles (username, email, department_id, full_name) VALUES ('eve_rnd', 'eve@company.com', 5, 'Eve Research');

INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Alpha System', 'Core migration project', 100000.00, '2023-01-01', 1);
INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Beta Platform', 'Web interface rollout', 50000.00, '2023-02-15', 1);
INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Gamma Analytics', 'Data warehouse setup', 75000.00, '2023-03-10', 5);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 4, 'Infrastructure Support');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (3, 5, 'Research Lead');

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, completion_percentage) VALUES (1, 1, 'Database Schema Design', 40, 100);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, completion_percentage) VALUES (1, 4, 'Server Configuration', 20, 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, completion_percentage) VALUES (2, 3, 'Campaign Plan', 15, 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, completion_percentage) VALUES (3, 5, 'Model Training', 80, 20);

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20) DEFAULT 'ID-000';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT DEFAULT 1.0;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10)