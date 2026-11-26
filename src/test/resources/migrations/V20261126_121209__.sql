DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev_role;
DROP ROLE IF EXISTS service_account_app;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    bio VARCHAR(1000),
    employment_date DATE NOT NULL,
    salary_grade INT DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    start_date DATE NOT NULL,
    deadline DATE,
    budget_allocation NUMERIC(15, 2),
    manager_id INT REFERENCES users_profiles(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(id),
    role_in_project VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 3,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE ROLE analyst_role;
CREATE ROLE junior_dev_role;
CREATE ROLE service_account_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO junior_dev_role;
GRANT SELECT ON projects TO junior_dev_role;
GRANT SELECT ON project_members TO junior_dev_role;
GRANT ALL PRIVILEGES ON TABLE departments TO service_account_app;
GRANT ALL PRIVILEGES ON TABLE users_profiles TO service_account_app;
GRANT ALL PRIVILEGES ON TABLE projects TO service_account_app;
GRANT ALL PRIVILEGES ON TABLE project_members TO service_account_app;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_account_app;
INSERT INTO departments (name, internal_code) VALUES ('Engineering', 'ENG-001'), ('Marketing', 'MKT-002'), ('Human Resources', 'HR-003'), ('Finance', 'FIN-004'), ('Operations', 'OPS-005');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('john_doe', 'john@example.com', 1, '2023-01-01'), ('jane_smith', 'jane@example.com', 1, '2023-02-15'), ('bob_admin', 'bob@example.com', 3, '2022-06-01');
INSERT INTO projects (title, description, start_date, budget_allocation, manager_id) VALUES ('Project Alpha', 'System migration', '2024-01-01', 50000.00, 1), ('Project Beta', 'New marketing campaign', '2024-03-01', 25000.00, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Analyze requirements', 1, 40), (1, 2, 'Setup server environment', 2, 20), (2, 2, 'Create landing page assets', 3, 30);
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead Architect'), (1, 2, 'Developer'), (2, 2, 'Lead Designer');
ALTER TABLE departments ADD COLUMN metadata_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN metadata_value VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_by INT;
ALTER TABLE project_tasks ADD COLUMN notes VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(50)[];
ALTER TABLE project_members ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN efficiency_rating INT;
INSERT INTO departments (name, internal_code) VALUES ('R&D', 'RD-006');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('alice_dev', 'alice@example.com', 1, '2024-01-10');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Gamma', '2024-05-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Initial Research');
INSERT INTO project_members (project_id, user_id) VALUES (3, 3);
INSERT INTO departments (name, internal_code) VALUES ('Legal', 'LEG-007');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('eve_legal', 'eve@example.com', 6, '2023-11-20');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Delta', '2024-06-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Compliance Review');
INSERT INTO project_members (project_id, user_id) VALUES (4, 4);
INSERT INTO departments (name, internal_code) VALUES ('Customer Support', 'SUP-008');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('frank_supp', 'frank@example.com', 7, '2024-02-01');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Epsilon', '2024-07-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'User Feedback Analysis');
INSERT INTO project_members (project_id, user_id) VALUES (5, 5);
INSERT INTO departments (name, internal_code) VALUES ('Sales', 'SAL-009');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('grace_sales', 'grace@example.com', 8, '2023-05-10');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Zeta', '2024-08-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (6, 'Lead Generation');
INSERT INTO project_members (project_id, user_id) VALUES (6, 6);
INSERT INTO departments (name, internal_code) VALUES ('IT Support', 'ITS-010');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('henry_it', 'henry@example.com', 9, '2022-09-12');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Theta', '2024-09-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (7, 'Hardware Audit');
INSERT INTO project_members (project_id, user_id) VALUES (7, 7);
INSERT INTO departments (name, internal_code) VALUES ('Facilities', 'FAC-011');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('iris_fac', 'iris@example.com', 10, '2021-04-20');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Iota', '2024-10-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (8, 'Office Renovation');
INSERT INTO project_members (project_id, user_id) VALUES (8, 8);
INSERT INTO departments (name, internal_code) VALUES ('Training', 'TRN-012');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('jack_trn', 'jack@example.com', 11, '2023-12-05');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Kappa', '2024-11-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (9, 'Staff Training Workshop');
INSERT INTO project_members (project_id, user_id) VALUES (9, 9);
INSERT INTO departments (name, internal_code) VALUES ('Logistics', 'LOG-013');
INSERT INTO users_profiles (username, email, department_id, employment_date) VALUES ('karen_log', 'karen@example.com', 12, '2022-03-30');
INSERT INTO projects (title, start_date, manager_id) VALUES ('Project Lambda', '2024-12-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (10, 'Inventory Optimization');
INSERT INTO project_members (project_id, user_id) VALUES (10, 10)