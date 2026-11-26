DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (dept_id, dept_name, office_location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, office_location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO users_profiles (user_id, full_name, email, dept_id) VALUES (1, 'Alice Smith', 'alice@example.com', 1);
INSERT INTO users_profiles (user_id, full_name, email, dept_id) VALUES (2, 'Bob Jones', 'bob@example.com', 2);
INSERT INTO projects (project_id, project_name, start_date, budget, owner_id) VALUES (101, 'Migration Project', '2023-01-01', 50000.00, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1, 101, 1, 'Initial Setup', 1);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (1, 1, 1, 'Started migration planning.');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_description) VALUES (1, 101, 1, 'Lead Architect');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN employee_rank INTEGER;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
UPDATE departments SET phone_extension = '1001' WHERE dept_id = 1;
UPDATE departments SET phone_extension = '1002' WHERE dept_id = 2;
UPDATE users_profiles SET internal_code = 'ENG-001' WHERE user_id = 1;
UPDATE users_profiles SET internal_code = 'MKT-001' WHERE user_id = 2;
UPDATE projects SET version_tag = 'v1.0.0', category = 'Infrastructure' WHERE project_id = 101;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 10 WHERE task_id = 1;
UPDATE task_comments SET is_pinned = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
INSERT INTO departments (dept_id, dept_name, office_location, phone_extension) VALUES (3, 'HR', 'Building C', '1003');
INSERT INTO departments (dept_id, dept_name, office_location, phone_extension) VALUES (4, 'Sales', 'Building D', '1004');
INSERT INTO departments (dept_id, dept_name, office_location, phone_extension) VALUES (5, 'Legal', 'Building E', '1005');
INSERT INTO users_profiles (user_id, full_name, email, dept_id, internal_code, employee_rank) VALUES (3, 'Charlie Brown', 'charlie@example.com', 3, 'HR-001', 5);
INSERT INTO users_profiles (user_id, full_name, email, dept_id, internal_code, employee_rank) VALUES (4, 'Diana Prince', 'diana@example.com', 4, 'SLS-001', 4);
INSERT INTO projects (project_id, project_name, start_date, budget, status, version_tag, category) VALUES (102, 'Brand Refresh', '2023-06-01', 25000.00, 'Planning', 'v0.5.0', 'Marketing');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours) VALUES (2, 102, 2, 'Design Assets', 2, 80);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body, is_pinned) VALUES (2, 2, 2, 'Gathering requirements.', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_description, is_primary) VALUES (2, 102, 2, 'Designer', TRUE);
UPDATE projects SET status = 'Active' WHERE project_id = 101;
UPDATE project_tasks SET actual_hours = 25 WHERE task_id = 2;
UPDATE users_profiles SET is_active = TRUE WHERE user_id = 3;
UPDATE users_profiles SET is_active = TRUE WHERE user_id = 4;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(10);
UPDATE departments SET cost_center = 'CC-001' WHERE dept_id = 1;
UPDATE departments SET cost_center = 'CC-002' WHERE dept_id = 2;
UPDATE departments SET cost_center = 'CC-003' WHERE dept_id = 3;
UPDATE departments SET cost_center = 'CC-004' WHERE dept_id = 4;
UPDATE departments SET cost_center = 'CC-005' WHERE dept_id = 5;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
UPDATE projects SET priority_level = 1 WHERE project_id = 101;
UPDATE projects SET priority_level = 2 WHERE project_id = 102;
ALTER TABLE users_profiles ADD COLUMN office_desk_number VARCHAR(10);
UPDATE users_profiles SET office_desk_number = 'A-101' WHERE user_id = 1;
UPDATE users_profiles SET office_desk_number = 'B-202' WHERE user_id = 2;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1;
UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 2;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
UPDATE task_comments SET visibility_level = 'Public' WHERE comment_id = 1;
UPDATE task_comments SET visibility_level = 'Private' WHERE comment_id = 2;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2023-06-01' WHERE assignment_id = 2;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'South' WHERE dept_id = 2;
ALTER TABLE users_profiles ADD COLUMN skill_set TEXT;
UPDATE users_profiles SET skill_set = 'SQL, Java' WHERE user_id = 1;
UPDATE users_profiles SET skill_set = 'Photoshop' WHERE user_id = 2;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
UPDATE projects SET client_name = 'Internal' WHERE project_id = 101;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 102;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
UPDATE project_tasks SET milestone_marker = TRUE WHERE task_id = 1;
UPDATE project_tasks SET milestone_marker = FALSE WHERE task_id = 2;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
UPDATE task_comments SET edit_count = 0 WHERE comment_id = 1;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 2;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE project_assignments SET end_date = '2023-12-31' WHERE assignment_id = 1;
UPDATE project_assignments SET end_date = '2024-06-30' WHERE assignment_id = 2;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
UPDATE departments SET budget_limit = 1000000.00 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 500000.00 WHERE dept_id = 2;