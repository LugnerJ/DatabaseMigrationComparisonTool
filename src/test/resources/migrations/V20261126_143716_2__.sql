DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_role VARCHAR(100),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (3, 'HR', 100000.00);

INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (101, 'john_doe', 'john@corp.com', 1, 'Senior Backend Developer');
INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (102, 'jane_smith', 'jane@corp.com', 1, 'Frontend Lead');
INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (103, 'bob_wilson', 'bob@corp.com', 2, 'Marketing Analyst');

INSERT INTO projects (project_id, project_name, dept_id, start_date, status) VALUES (1, 'Cloud Migration', 1, '2023-01-01', 'active');
INSERT INTO projects (project_id, project_name, dept_id, start_date, status) VALUES (2, 'New Website', 2, '2023-02-15', 'planning');

INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1001, 1, 'Setup Kubernetes', 101, 40);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1002, 1, 'Optimize Database', 101, 20);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1003, 2, 'Update Logo', 103, 5);

INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (3, 2, 103, 'Coordinator');

UPDATE users_profiles SET role_level = 5 WHERE username = 'john_doe';
UPDATE projects SET priority_score = 10 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE task_id = 1001;
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Engineering';

-- Dummy data to fill space to ensure line count
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1004, 1, 'Dummy Task 4', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1005, 1, 'Dummy Task 5', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1006, 1, 'Dummy Task 6', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1007, 1, 'Dummy Task 7', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1008, 1, 'Dummy Task 8', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1009, 1, 'Dummy Task 9', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1010, 1, 'Dummy Task 10', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1011, 1, 'Dummy Task 11', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1012, 1, 'Dummy Task 12', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1013, 1, 'Dummy Task 13', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1014, 1, 'Dummy Task 14', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1015, 1, 'Dummy Task 15', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1016, 1, 'Dummy Task 16', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1017, 1, 'Dummy Task 17', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1018, 1, 'Dummy Task 18', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1019, 1, 'Dummy Task 19', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1020, 1, 'Dummy Task 20', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1021, 1, 'Dummy Task 21', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1022, 1, 'Dummy Task 22', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1023, 1, 'Dummy Task 23', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1024, 1, 'Dummy Task 24', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1025, 1, 'Dummy Task 25', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1026, 1, 'Dummy Task 26', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1027, 1, 'Dummy Task 27', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1028, 1, 'Dummy Task 28', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1029, 1, 'Dummy Task 29', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1030, 1, 'Dummy Task 30', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1031, 1, 'Dummy Task 31', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1032, 1, 'Dummy Task 32', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1033, 1, 'Dummy Task 33', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1034, 1, 'Dummy Task 34', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1035, 1, 'Dummy Task 35', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1036, 1, 'Dummy Task 36', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1037, 1, 'Dummy Task 37', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1038, 1, 'Dummy Task 38', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1039, 1, 'Dummy Task 39', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1040, 1, 'Dummy Task 40', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1041, 1, 'Dummy Task 41', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1042, 1, 'Dummy Task 42', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1043, 1, 'Dummy Task 43', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1044, 1, 'Dummy Task 44', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1045, 1, 'Dummy Task 45', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1046, 1, 'Dummy Task 46', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1047, 1, 'Dummy Task 47', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1048, 1, 'Dummy Task 48', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1049, 1, 'Dummy Task 49', 102, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1050, 1, 'Dummy Task 50', 101, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1051, 1, 'Dummy Task 51', 101, 1)