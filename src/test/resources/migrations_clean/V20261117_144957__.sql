DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS guest_user;

CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    owner_id INT REFERENCES users(id),
    priority_level INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description VARCHAR(100),
    joined_at DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id INT PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INT,
    notes TEXT,
    difficulty_rating INT,
    estimated_hours INT,
    actual_hours INT,
    review_status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE users TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO worker_role;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO worker_role;
GRANT SELECT ON TABLE departments TO worker_role;

GRANT manager_role TO admin_user;
GRANT worker_role TO guest_user;

INSERT INTO departments (id, name, budget, location, established_date, internal_code) VALUES (1, 'Engineering', 500000.00, 'Building A', '2020-01-01', 'ENG-01');
INSERT INTO departments (id, name, budget, location, established_date, internal_code) VALUES (2, 'HR', 100000.00, 'Building B', '2020-02-01', 'HR-02');
INSERT INTO users (id, username, email, department_id, is_admin) VALUES (1, 'alice', 'alice@company.com', 1, TRUE);
INSERT INTO users (id, username, email, department_id, is_admin) VALUES (2, 'bob', 'bob@company.com', 1, FALSE);
INSERT INTO projects (id, title, description, start_date, end_date, status, owner_id) VALUES (1, 'Database Migration', 'Migrate old data to new schema', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (1, 1, 'Setup Tables', 2, '2023-06-01', 5);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (2, 1, 'Setup Users', 2, '2023-06-05', 3);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (3, 1, 'Permissions', 1, '2023-06-10', 4);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (4, 1, 'Indexing', 2, '2023-06-15', 2);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (5, 1, 'Constraints', 1, '2023-06-20', 3);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (6, 1, 'Performance Tuning', 1, '2023-06-25', 5);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (7, 1, 'Testing', 2, '2023-07-01', 3);
INSERT INTO project_tasks (id, project_id, title, assigned_to, deadline, difficulty_rating) VALUES (8, 1, 'Documentation', 1, '2023-07-05', 1);

ALTER TABLE users ADD COLUMN age_years INT DEFAULT 25;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN department_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_pct INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);