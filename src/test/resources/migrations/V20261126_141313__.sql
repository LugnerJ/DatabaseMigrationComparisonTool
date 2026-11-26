DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_center VARCHAR(50)
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE,
    salary_grade INTEGER,
    status VARCHAR(20) DEFAULT 'active',
    internal_phone VARCHAR(20),
    emergency_contact VARCHAR(255),
    certifications TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    region VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    status_code VARCHAR(20),
    priority_label VARCHAR(10),
    deadline DATE
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;
INSERT INTO departments (name, code, budget_center) VALUES ('Engineering', 'ENG', 'CENT-01');
INSERT INTO departments (name, code, budget_center) VALUES ('Human Resources', 'HR', 'CENT-02');
INSERT INTO departments (name, code, budget_center) VALUES ('Finance', 'FIN', 'CENT-03');
INSERT INTO departments (name, code, budget_center) VALUES ('Operations', 'OPS', 'CENT-04');
INSERT INTO departments (name, code, budget_center) VALUES ('Sales', 'SAL', 'CENT-05');
INSERT INTO users_profiles (username, email, department_id, hired_date, internal_phone, certifications) VALUES ('jdoe', 'jdoe@corp.com', 1, '2023-01-10', '555-0101', 'PMP, CSM');
INSERT INTO users_profiles (username, email, department_id, hired_date, internal_phone, certifications) VALUES ('asmith', 'asmith@corp.com', 1, '2023-02-15', '555-0102', 'AWS-SAA');
INSERT INTO users_profiles (username, email, department_id, hired_date) VALUES ('bwayne', 'bwayne@corp.com', 2, '2022-05-20');
INSERT INTO projects (title, budget, start_date, manager_id, priority_level, is_confidential, region) VALUES ('Alpha Project', 100000.00, '2024-01-01', 1, 1, FALSE, 'North America');
INSERT INTO projects (title, budget, start_date, manager_id, priority_level, is_confidential, region) VALUES ('Beta Project', 250000.00, '2024-02-01', 2, 2, TRUE, 'North America');
INSERT INTO project_tasks (project_id, assigned_to, description, estimated_hours, status_code, priority_label, deadline) VALUES (1, 2, 'Database Schema Design', 40, 'IN_PROGRESS', 'LOW', '2024-12-31');
INSERT INTO project_tasks (project_id, assigned_to, description, estimated_hours, status_code, priority_label, deadline) VALUES (1, 1, 'Review Requirements', 20, 'TODO', 'LOW', '2024-12-31');
INSERT INTO project_tasks (project_id, assigned_to, description, estimated_hours, status_code, priority_label, deadline) VALUES (2, 2, 'API Integration', 80, 'TODO', 'HIGH', '2024-12-31');
INSERT INTO project_tasks (project_id, assigned_to, description, estimated_hours, status_code, priority_label, deadline) VALUES (1, 3, 'Documentation cleanup', 10, 'TODO', 'LOW', '2024-06-01');
INSERT INTO project_tasks (project_id, assigned_to, description, estimated_hours, status_code, priority_label, deadline) VALUES (2, 1, 'Security Audit', 30, 'TODO', 'HIGH', '2024-07-01');
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 1, 'Admin', 200);
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (2, 3, 'Support', 50);
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 2, 'Contributor', 100);
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (2, 2, 'Lead', 100);
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
REVOKE ALL PRIVILEGES ON TABLE departments FROM junior_dev;
GRANT USAGE ON SCHEMA public TO analyst_role;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON users_profiles TO junior_dev;
SELECT count(*) FROM projects;
SELECT count(*) FROM users_profiles;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;
SELECT count(*) FROM departments;
SELECT * FROM projects WHERE is_confidential = TRUE;
SELECT * FROM users_profiles WHERE status = 'active';
SELECT * FROM project_tasks WHERE priority_label = 'HIGH';
SELECT * FROM project_members WHERE hours_allocated > 50;
SELECT * FROM departments WHERE is_active = TRUE;
SELECT id FROM projects ORDER BY id ASC;
SELECT id FROM users_profiles ORDER BY id ASC;
SELECT task_id FROM project_tasks ORDER BY task_id ASC;
SELECT project_id, user_id FROM project_members ORDER BY project_id ASC;
SELECT id FROM departments ORDER BY id ASC;
SELECT 1;