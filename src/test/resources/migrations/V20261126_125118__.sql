DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS service_account_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2)
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE,
    years_of_experience INTEGER,
    bio TEXT,
    is_verified BOOLEAN DEFAULT FALSE,
    profile_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id),
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE
);
CREATE ROLE service_account_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_user;
INSERT INTO departments (name, description, budget) VALUES ('Engineering', 'Software development and infrastructure', 500000.00);
INSERT INTO departments (name, description, budget) VALUES ('Marketing', 'Growth and acquisition', 250000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 2);
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Migration Project', 'in_progress', 5, 100000.00);
INSERT INTO project_members (project_id, user_id, role_assigned, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 'completed', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 2, 'Migration Documentation', 'pending', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Review Security Roles', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 2, 'User Acceptance Testing', 'in_progress', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Performance Tuning', 'planned', 25);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 2, 'Final Report Generation', 'planned', 5);
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
UPDATE users_profiles SET internal_rank = 1 WHERE username = 'jdoe';
UPDATE users_profiles SET internal_rank = 2 WHERE username = 'asmith';
UPDATE projects SET project_notes = 'High priority migration task' WHERE title = 'Migration Project';
UPDATE project_tasks SET priority_level = 'high' WHERE task_name = 'Database Schema Setup';
UPDATE project_tasks SET priority_level = 'low' WHERE task_name = 'Migration Documentation';
UPDATE project_tasks SET priority_level = 'high' WHERE task_name = 'Review Security Roles';
UPDATE project_tasks SET priority_level = 'medium' WHERE task_name = 'User Acceptance Testing';
UPDATE project_tasks SET priority_level = 'high' WHERE task_name = 'Performance Tuning';
UPDATE project_tasks SET priority_level = 'low' WHERE task_name = 'Final Report Generation';
INSERT INTO departments (name, description, budget) VALUES ('HR', 'Human resources management', 100000.00);
INSERT INTO departments (name, description, budget) VALUES ('Finance', 'Financial planning and analysis', 300000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id, internal_rank) VALUES ('bwayne', 'bwayne@example.com', 'Bruce', 'Wayne', 3, 5);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id, internal_rank) VALUES ('ckent', 'ckent@example.com', 'Clark', 'Kent', 4, 4);
UPDATE users_profiles SET bio = 'Senior developer' WHERE username = 'jdoe';
UPDATE users_profiles SET bio = 'Marketing manager' WHERE username = 'asmith';
UPDATE users_profiles SET bio = 'HR lead' WHERE username = 'bwayne';
UPDATE users_profiles SET bio = 'Finance lead' WHERE username = 'ckent';
UPDATE projects SET budget_allocated = 120000.00 WHERE title = 'Migration Project';
UPDATE project_tasks SET actual_hours = 22 WHERE task_name = 'Database Schema Setup';
UPDATE project_tasks SET actual_hours = 12 WHERE task_name = 'Migration Documentation';
UPDATE project_tasks SET status = 'in_progress' WHERE status = 'pending';
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'in_progress' AND budget_allocated > 100000;
DELETE FROM project_tasks WHERE task_name = 'Final Report Generation';
UPDATE users_profiles SET is_verified = TRUE WHERE username = 'jdoe';
UPDATE users_profiles SET is_verified = TRUE WHERE username = 'bwayne';
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';
GRANT SELECT ON departments TO service_account_user;
GRANT UPDATE (bio) ON users_profiles TO service_account_user;
GRANT INSERT, SELECT ON project_tasks TO service_account_user;
INSERT INTO projects (title, status, priority, budget_allocated) VALUES ('Cloud Infra Upgrade', 'planned', 2, 50000.00);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'AWS setup', 'planned', 50);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Security Group setup', 'planned', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Monitoring integration', 'planned', 20);
UPDATE project_tasks SET is_urgent = TRUE WHERE task_name = 'AWS setup';
UPDATE projects SET project_notes = 'Infrastructure upgrade for fiscal year' WHERE title = 'Cloud Infra Upgrade';
UPDATE users_profiles SET profile_status = 'inactive' WHERE username = 'ckent';
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE departments SET budget = budget - 20000 WHERE name = 'Finance';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Database Schema Setup';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'AWS setup';
UPDATE projects SET manager_id = 1 WHERE title = 'Migration Project';
UPDATE projects SET manager_id = 2 WHERE title = 'Cloud Infra Upgrade';
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Cloud Specialist');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 1, 'Infrastructure Advisor')