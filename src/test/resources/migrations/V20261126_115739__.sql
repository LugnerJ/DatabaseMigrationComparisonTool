DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES profiles(profile_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority SMALLINT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    profile_id INTEGER REFERENCES profiles(profile_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES profiles(profile_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    progress INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50)
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE profiles TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO profiles (username, email, first_name, last_name) VALUES ('john_doe', 'john@example.com', 'John', 'Doe');
INSERT INTO profiles (username, email, first_name, last_name) VALUES ('jane_smith', 'jane@example.com', 'Jane', 'Smith');

INSERT INTO projects (project_name, start_date, end_date, status, manager_id, dept_id, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'active', 1, 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id, dept_id, priority) VALUES ('Brand Refresh', '2023-03-01', '2023-06-01', 'planned', 2, 2, 2);

INSERT INTO project_tasks (project_id, assignee_id, title, description, due_date, progress, estimated_hours, actual_hours, task_type) VALUES (1, 1, 'Architecture Review', 'Review cloud infrastructure', '2023-02-01', 100, 40, 38, 'development');
INSERT INTO project_tasks (project_id, assignee_id, title, description, due_date, progress, estimated_hours, actual_hours, task_type) VALUES (1, 2, 'Migration Script', 'Create data migration scripts', '2023-03-15', 50, 80, 40, 'development');
INSERT INTO project_tasks (project_id, assignee_id, title, description, due_date, progress, estimated_hours, actual_hours, task_type) VALUES (2, 2, 'Logo Design', 'Design new company logo', '2023-04-01', 10, 20, 0, 'design');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;

ALTER TABLE profiles ADD COLUMN hire_date DATE;
ALTER TABLE profiles ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE profiles ADD COLUMN job_title VARCHAR(100);

-- Extended dummy data injection via dummy updates
UPDATE profiles SET job_title = 'Senior Developer' WHERE username = 'john_doe';
UPDATE profiles SET job_title = 'Marketing Manager' WHERE username = 'jane_smith';

-- Finalizing database schema structure for potential reporting
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Support', 'Building E', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (6, 'R&D', 'Building F', 750000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (7, 'Finance', 'Building G', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (8, 'Legal', 'Building H', 50000.00);

-- Cleanup of temporary role privileges
REVOKE ALL ON TABLE departments FROM analyst_user;
GRANT SELECT (dept_id, dept_name) ON TABLE departments TO analyst_user;

-- End of migration script sequence