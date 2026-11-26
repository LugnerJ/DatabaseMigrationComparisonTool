DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_id INTEGER
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    completion_status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
INSERT INTO departments (dept_name, location, budget_limit) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, location, budget_limit) VALUES ('Marketing', 'Floor 2', 250000.00);
INSERT INTO departments (dept_name, location, budget_limit) VALUES ('Sales', 'Floor 3', 300000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO projects (project_name, owner_id, start_date, priority_rank) VALUES ('Cloud Migration', 1, '2024-01-01', 1);
INSERT INTO projects (project_name, owner_id, start_date, priority_rank) VALUES ('New Brand Campaign', 2, '2024-02-01', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Setup infrastructure', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Database scaling', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (2, 2, 'Market research', 15);
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 2, 'Marketing Lead');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_dev';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob_mark';
UPDATE projects SET progress_percentage = 10 WHERE project_name = 'Cloud Migration';
UPDATE departments SET manager_name = 'Sarah Smith' WHERE dept_name = 'Engineering';
UPDATE departments SET manager_name = 'John Doe' WHERE dept_name = 'Marketing';
UPDATE departments SET manager_name = 'Jane Roe' WHERE dept_name = 'Sales';
INSERT INTO users (username, email, department_id) VALUES ('charlie_sales', 'charlie@company.com', 3);
INSERT INTO projects (project_name, owner_id, start_date, priority_rank) VALUES ('Q1 Strategy', 3, '2024-03-01', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (3, 3, 'Sales meeting', 5);
INSERT INTO project_members (project_id, user_id, role_description) VALUES (3, 3, 'Sales Manager');
UPDATE projects SET progress_percentage = 5 WHERE project_name = 'Q1 Strategy';
UPDATE users SET access_level = 2 WHERE username = 'alice_dev';
UPDATE users SET access_level = 2 WHERE username = 'bob_mark';
UPDATE users SET access_level = 3 WHERE username = 'charlie_sales';
COMMIT;