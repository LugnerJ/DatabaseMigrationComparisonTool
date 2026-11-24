DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code VARCHAR(20)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    role_id INT REFERENCES roles(role_id),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    full_name VARCHAR(200),
    phone_number VARCHAR(20),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON roles TO reporting_analyst;
GRANT SELECT ON departments TO reporting_analyst;
GRANT SELECT ON users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

ALTER TABLE roles ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO roles VALUES (1, 'Admin', 10, CURRENT_TIMESTAMP, NULL);
INSERT INTO roles VALUES (2, 'Developer', 5, CURRENT_TIMESTAMP, NULL);
INSERT INTO roles VALUES (3, 'Viewer', 1, CURRENT_TIMESTAMP, NULL);

INSERT INTO departments VALUES (101, 'Engineering', 'Building A', 'ENG-001', NULL);
INSERT INTO departments VALUES (102, 'HR', 'Building B', 'HR-001', NULL);
INSERT INTO departments VALUES (103, 'Finance', 'Building C', 'FIN-001', NULL);

INSERT INTO users VALUES (1, 'admin_user', 'admin@corp.com', 1, 101, TRUE, CURRENT_TIMESTAMP, 'hash_placeholder');
INSERT INTO users VALUES (2, 'dev_user', 'dev@corp.com', 2, 101, TRUE, CURRENT_TIMESTAMP, 'hash_placeholder');
INSERT INTO users VALUES (3, 'guest_user', 'guest@corp.com', 3, 102, TRUE, CURRENT_TIMESTAMP, 'hash_placeholder');

INSERT INTO projects VALUES (1, 'Migration Project', '2023-01-01', '2024-12-31', 'Active', 1, 'Core database migration');
INSERT INTO projects VALUES (2, 'UI Refactor', '2023-06-01', '2024-06-01', 'Planning', 2, 'React based overhaul');

INSERT INTO project_tasks VALUES (1, 1, 'Initial Schema setup', 2, '2023-12-01', 'Done', 40);
INSERT INTO project_tasks VALUES (2, 1, 'Data integrity check', 2, '2023-12-15', 'Pending', 20);

INSERT INTO task_comments VALUES (1, 1, 1, 'Great progress on schema', CURRENT_TIMESTAMP, FALSE);
INSERT INTO task_comments VALUES (2, 1, 2, 'Almost finished with primary keys', CURRENT_TIMESTAMP, FALSE);

INSERT INTO project_assignments VALUES (1, 1, 2, 100.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments VALUES (2, 2, 2, 50.50, CURRENT_TIMESTAMP, TRUE);

INSERT INTO user_profiles VALUES (1, 1, 'Admin User', '555-0100', 'Chief Architect', '1980-01-01', 'Contact A');
INSERT INTO user_profiles VALUES (2, 2, 'Dev User', '555-0101', 'Senior Dev', '1990-05-05', 'Contact B');
INSERT INTO user_profiles VALUES (3, 3, 'Guest User', '555-0102', 'Intern', '2000-10-10', 'Contact C');

INSERT INTO project_members VALUES (1, 1, 1, '2023-01-01', 'Lead');
INSERT INTO project_members VALUES (2, 1, 2, '2023-01-01', 'Contributor');