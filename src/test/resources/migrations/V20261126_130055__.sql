DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    department_id INTEGER REFERENCES departments(id),
    years_of_experience INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES profiles(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    complexity_score INTEGER,
    assigned_to INTEGER REFERENCES profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON profiles TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Data Science', 'Building B', 750000.00);

INSERT INTO profiles (username, email, bio, department_id, years_of_experience, status) VALUES ('dev_lead', 'lead@corp.com', 'System Architect', 1, 10, 'Active');
INSERT INTO profiles (username, email, bio, department_id, years_of_experience, status) VALUES ('data_wiz', 'wiz@corp.com', 'ML Specialist', 2, 5, 'Active');

INSERT INTO projects (project_code, title, start_date, end_date, priority_level, manager_id) VALUES ('PRJ-001', 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (project_code, title, start_date, end_date, priority_level, manager_id) VALUES ('PRJ-002', 'Neural Network Training', '2024-02-01', '2024-11-30', 2, 2);

INSERT INTO project_tasks (project_id, task_name, complexity_score, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Design', 8, 1, '2024-03-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, task_name, complexity_score, assigned_to, due_date, estimated_hours) VALUES (2, 'Model Optimization', 9, 2, '2024-04-15 17:00:00', 80);

ALTER TABLE profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_lead';
UPDATE projects SET progress_percentage = 10 WHERE project_code = 'PRJ-001';
UPDATE project_tasks SET priority_label = 'High' WHERE task_name = 'Database Schema Design';
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE project_members SET hours_allocated = 20 WHERE role_assigned = 'Lead';

COMMENT ON TABLE departments IS 'Department hierarchy and budgeting information';
COMMENT ON TABLE profiles IS 'Employee profile details';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE project_tasks IS 'Individual tasks associated with projects';

INSERT INTO project_members (project_id, profile_id, role_assigned, hours_allocated) VALUES (1, 1, 'Manager', 40);
INSERT INTO project_members (project_id, profile_id, role_assigned, hours_allocated) VALUES (2, 2, 'Lead', 80);

SELECT COUNT(*) FROM profiles;
SELECT AVG(budget) FROM departments;
SELECT title FROM projects WHERE priority_level < 3;
SELECT task_name FROM project_tasks WHERE is_completed = FALSE;
SELECT username FROM profiles WHERE years_of_experience > 7;

INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR-01');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building D', 300000.00, 'SAL-01');

ALTER TABLE profiles ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;

VACUUM ANALYZE departments;
VACUUM ANALYZE profiles;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;

SELECT * FROM profiles WHERE department_id = 1;
SELECT * FROM projects WHERE manager_id = 1;
SELECT * FROM project_tasks WHERE project_id = 1;
SELECT * FROM project_members WHERE project_id = 2;
SELECT * FROM departments ORDER BY budget DESC;