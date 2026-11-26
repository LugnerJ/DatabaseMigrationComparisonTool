DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    profile_bio TEXT,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline DATE,
    completion_percentage INTEGER DEFAULT 0,
    severity_score INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_logged NUMERIC(10, 2),
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON users TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocated) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocated) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO users (user_id, username, email, dept_id, salary, is_admin) VALUES (101, 'alice', 'alice@company.com', 1, 95000, TRUE);
INSERT INTO users (user_id, username, email, dept_id, salary, is_admin) VALUES (102, 'bob', 'bob@company.com', 1, 80000, FALSE);
INSERT INTO projects (project_id, project_name, start_date, lead_user_id, status, priority_level) VALUES (5001, 'Alpha', '2023-01-01', 101, 'active', 1);
INSERT INTO project_members (membership_id, project_id, user_id, role_assigned) VALUES (9001, 5001, 102, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, completion_percentage, severity_score) VALUES (7001, 5001, 'Setup DB', 102, '2023-12-31', 50, 10);
INSERT INTO project_assignments (assignment_id, task_id, user_id, hours_logged) VALUES (3001, 7001, 102, 12.5);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
UPDATE users SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET completion_percentage = 100 WHERE completion_percentage > 90;
UPDATE departments SET budget_allocated = budget_allocated * 1.1 WHERE dept_name = 'Engineering';
DELETE FROM project_assignments WHERE hours_logged = 0;
DELETE FROM project_members WHERE role_assigned IS NULL;
DELETE FROM project_tasks WHERE severity_score < 0;
INSERT INTO users (user_id, username, email, dept_id, salary) SELECT 200 + i, 'temp_user_' || i, 'temp' || i || '@test.com', 1, 30000 FROM generate_series(1, 10) AS i;
UPDATE projects SET project_name = UPPER(project_name);
UPDATE users SET profile_bio = 'Senior engineer with extensive experience in PostgreSQL migration strategies and schema design optimization techniques for high performance systems.' WHERE username = 'alice';
UPDATE users SET profile_bio = 'Junior developer focused on frontend implementation and task management integration within the existing infrastructure.' WHERE username = 'bob';
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, severity_score) VALUES (8001, 5001, 'Refactor legacy code', 101, '2024-06-01', 5);
UPDATE project_tasks SET completion_percentage = 20 WHERE task_id = 8001;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
CREATE INDEX idx_user_dept ON users(dept_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
VACUUM ANALYZE users;
VACUUM ANALYZE projects;
COMMIT;