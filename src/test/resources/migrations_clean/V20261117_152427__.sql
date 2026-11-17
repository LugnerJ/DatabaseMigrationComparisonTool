DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INT REFERENCES user_profiles(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES user_profiles(user_id)
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_viewer;
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('HR', 100000.00);
INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Rebranding', '2023-06-01', 2, 'planned');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Refactor DB', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Update API', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Design Logo', 1, 2);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles RENAME COLUMN bio TO profile_description;
UPDATE user_profiles SET region = 'North' WHERE username = 'alice_dev';
UPDATE user_profiles SET region = 'South' WHERE username = 'bob_mkt';
UPDATE user_profiles SET region = 'East' WHERE username = 'charlie_hr';
UPDATE departments SET office_location = 'New York' WHERE department_name = 'Engineering';
UPDATE departments SET office_location = 'London' WHERE department_name = 'Marketing';
UPDATE departments SET office_location = 'Berlin' WHERE department_name = 'HR';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Refactor DB';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Update API';
UPDATE project_tasks SET estimated_hours = 15 WHERE task_name = 'Design Logo';
UPDATE projects SET progress_percentage = 45 WHERE project_name = 'Cloud Migration';
UPDATE projects SET progress_percentage = 5 WHERE project_name = 'Rebranding';
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
UPDATE projects SET priority_score = 9.5 WHERE project_name = 'Cloud Migration';
UPDATE projects SET priority_score = 7.2 WHERE project_name = 'Rebranding';
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_remote = TRUE WHERE department_name = 'Marketing';
ALTER TABLE user_profiles ADD COLUMN access_level INT DEFAULT 1;
UPDATE user_profiles SET access_level = 10 WHERE username = 'alice_dev';
UPDATE user_profiles SET access_level = 5 WHERE username = 'bob_mkt';
UPDATE user_profiles SET access_level = 2 WHERE username = 'charlie_hr';
ALTER TABLE project_members ADD COLUMN hours_worked INT DEFAULT 0;
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Coordinator');