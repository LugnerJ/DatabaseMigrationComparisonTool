DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    preferences TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority INT,
    status VARCHAR(50),
    created_by INT REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN employee_code VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN seniority_level INT;
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
INSERT INTO departments (department_id, name, budget, manager_name, floor_number) VALUES (1, 'Engineering', 500000.00, 'Alice Smith', 3);
INSERT INTO departments (department_id, name, budget, manager_name, floor_number) VALUES (2, 'Marketing', 250000.00, 'Bob Jones', 2);
INSERT INTO users (user_id, username, email, department_id, role) VALUES (1, 'jdoe', 'jdoe@example.com', 1, 'Developer');
INSERT INTO users (user_id, username, email, department_id, role) VALUES (2, 'asmith', 'asmith@example.com', 1, 'Manager');
INSERT INTO projects (project_id, project_name, status, owner_id) VALUES (101, 'Cloud Migration', 'Active', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1, 101, 'Setup DB', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (2, 101, 'Configure Networking', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (3, 101, 'Security Review', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (4, 101, 'User Training', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (5, 101, 'Deploy App', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (6, 101, 'Audit Logs', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (7, 101, 'Final Approval', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (8, 101, 'Cleanup', 4);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (9, 101, 'Documentation', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (10, 101, 'Handover', 2);
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET seniority_level = 5 WHERE user_id = 2;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 101;
UPDATE project_tasks SET estimated_hours = 40 WHERE project_id = 101;
UPDATE departments SET contact_email = 'eng@company.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE department_id = 2;
UPDATE users SET office_location = 'Building A' WHERE user_id = 1;
UPDATE users SET office_location = 'Building A' WHERE user_id = 2;
UPDATE projects SET priority_score = 9.5 WHERE project_id = 101;
UPDATE project_tasks SET difficulty_rating = 8 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_rating = 9 WHERE task_id = 2;
UPDATE project_tasks SET difficulty_rating = 7 WHERE task_id = 3;
UPDATE project_tasks SET difficulty_rating = 5 WHERE task_id = 4;
UPDATE project_tasks SET difficulty_rating = 6 WHERE task_id = 5;
UPDATE project_tasks SET difficulty_rating = 4 WHERE task_id = 6;
UPDATE project_tasks SET difficulty_rating = 9 WHERE task_id = 7;
UPDATE project_tasks SET difficulty_rating = 2 WHERE task_id = 8;
UPDATE project_tasks SET difficulty_rating = 3 WHERE task_id = 9;
UPDATE project_tasks SET difficulty_rating = 5 WHERE task_id = 10;
COMMIT;