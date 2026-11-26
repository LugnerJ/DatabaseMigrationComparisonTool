DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    rank_level INTEGER DEFAULT 1,
    hire_date DATE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    lead_id INTEGER REFERENCES user_profiles(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    severity_level INTEGER,
    tags TEXT[],
    revision_count INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON user_profiles TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 300000.00);

INSERT INTO user_profiles (username, email, department_id, rank_level) VALUES ('alice', 'alice@company.com', 1, 5);
INSERT INTO user_profiles (username, email, department_id, rank_level) VALUES ('bob', 'bob@company.com', 1, 3);
INSERT INTO user_profiles (username, email, department_id, rank_level) VALUES ('charlie', 'charlie@company.com', 2, 2);
INSERT INTO user_profiles (username, email, department_id, rank_level) VALUES ('david', 'david@company.com', 3, 4);
INSERT INTO user_profiles (username, email, department_id, rank_level) VALUES ('eve', 'eve@company.com', 4, 3);

INSERT INTO projects (name, lead_id, status, priority) VALUES ('Cloud Migration', 1, 'in-progress', 10);
INSERT INTO projects (name, lead_id, status, priority) VALUES ('Data Warehouse', 1, 'planned', 8);
INSERT INTO projects (name, lead_id, status, priority) VALUES ('Compliance Audit', 3, 'in-progress', 9);
INSERT INTO projects (name, lead_id, status, priority) VALUES ('Global Sales App', 4, 'planned', 7);
INSERT INTO projects (name, lead_id, status, priority) VALUES ('Brand Refresh', 5, 'in-progress', 5);

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, severity_level, tags) VALUES (1, 'Server Setup', 2, 40, 1, ARRAY['infra', 'cloud']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, severity_level, tags) VALUES (1, 'DB Migration', 2, 80, 2, ARRAY['db', 'sql']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, severity_level, tags) VALUES (2, 'Schema Design', 1, 20, 1, ARRAY['db']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, severity_level, tags) VALUES (3, 'Policy Review', 3, 10, 3, ARRAY['legal']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, severity_level, tags) VALUES (4, 'Mobile UI', 4, 60, 2, ARRAY['frontend']);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20) DEFAULT '1.0.0';
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(50);