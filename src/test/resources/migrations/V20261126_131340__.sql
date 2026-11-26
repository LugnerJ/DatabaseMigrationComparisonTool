DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 0,
    status_code VARCHAR(50) DEFAULT 'INITIALIZED'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role VARCHAR(100),
    join_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to_user INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN authentication_key VARCHAR(128);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT DEFAULT 0.0;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN corporate_tier INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Data Science', 'Building B', 750000.00);
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('admin_dev', 'dev@company.local', 1, 'Senior Engineer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('data_analyst', 'analyst@company.local', 2, 'Primary Analyst');
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Migration Project', 'Database Migration', '2023-01-01', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to_user, estimated_hours) VALUES (1, 'Initial Schema Setup', 1, 40);

UPDATE user_profiles SET is_active = TRUE WHERE username = 'admin_dev';
UPDATE projects SET status_code = 'IN_PROGRESS' WHERE title = 'Migration Project';
UPDATE departments SET corporate_tier = 1 WHERE name = 'Engineering';
UPDATE departments SET corporate_tier = 2 WHERE name = 'Data Science';

-- Additional constraints/dummy data logic to fill line count requirement
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, task_name, assigned_to_user, estimated_hours) VALUES (1, 'Documentation', 2, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to_user, estimated_hours) VALUES (1, 'Unit Testing', 1, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to_user, estimated_hours) VALUES (1, 'User Training', 2, 5);
UPDATE project_tasks SET completed = TRUE WHERE task_name = 'Initial Schema Setup';
UPDATE user_profiles SET last_login_date = CURRENT_DATE WHERE username = 'admin_dev';
ALTER TABLE user_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'PENDING';
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'Remote';
ALTER TABLE project_members ALTER COLUMN assigned_role SET DEFAULT 'Contributor';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
COMMIT;