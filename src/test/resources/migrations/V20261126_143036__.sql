DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE,
    years_of_experience INTEGER,
    salary_grade SMALLINT,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(100),
    severity_level SMALLINT
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT, UPDATE(status) ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO developer_user;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);

INSERT INTO departments (name, code, budget, office_location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Marketing', 'MKT', 250000.00, 'Building B');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Sales', 'SLS', 300000.00, 'Building C');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Human Resources', 'HR', 100000.00, 'Building D');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Finance', 'FIN', 400000.00, 'Building E');

INSERT INTO user_profiles (username, email, first_name, last_name, salary_grade) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 5);
INSERT INTO user_profiles (username, email, first_name, last_name, salary_grade) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 6);
INSERT INTO user_profiles (username, email, first_name, last_name, salary_grade) VALUES ('bwayne', 'bwayne@example.com', 'Bruce', 'Wayne', 10);
INSERT INTO user_profiles (username, email, first_name, last_name, salary_grade) VALUES ('ckent', 'ckent@example.com', 'Clark', 'Kent', 7);
INSERT INTO user_profiles (username, email, first_name, last_name, salary_grade) VALUES ('dprince', 'dprince@example.com', 'Diana', 'Prince', 8);

INSERT INTO projects (title, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (title, status, priority) VALUES ('Mobile App Redesign', 'PLANNING', 2);
INSERT INTO projects (title, status, priority) VALUES ('Data Warehouse Audit', 'ON_HOLD', 3);
INSERT INTO projects (title, status, priority) VALUES ('Security Patch', 'COMPLETED', 1);
INSERT INTO projects (title, status, priority) VALUES ('API Documentation', 'IN_PROGRESS', 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (1, 'Setup Instances', 20, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (1, 'Data Sync', 40, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (2, 'Design Mockups', 15, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (2, 'User Testing', 10, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (3, 'Analyze Logs', 30, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (3, 'Generate Report', 5, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (4, 'Code Review', 8, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (4, 'Deploy Update', 2, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (5, 'Write Specs', 20, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, severity_level) VALUES (5, 'Update Swagger', 10, 2);

GRANT manager_role TO developer_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE user_profiles TO developer_user;
GRANT SELECT ON TABLE project_members TO developer_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM manager_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role