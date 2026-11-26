DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    performance_rating INTEGER DEFAULT 3
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    deadline DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('HR', 150000, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 400000, 'Building B');

INSERT INTO projects (project_name, status) VALUES ('Database Migration', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('Cloud Integration', 'Planned');
INSERT INTO projects (project_name, status) VALUES ('User Portal', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Mobile App', 'Cancelled');
INSERT INTO projects (project_name, status) VALUES ('Security Audit', 'In Progress');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Setup Schema', 1, 10);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Migrate Data', 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'API Design', 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (5, 'Pentesting', 1, 50);

ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN internal_id VARCHAR(50);

INSERT INTO users (username, email, password_hash) VALUES ('new_employee', 'staff@company.com', 'iAmAHighlySecure!Password!1');

GRANT SELECT, INSERT, UPDATE ON users TO PUBLIC;
GRANT SELECT, INSERT, UPDATE ON projects TO PUBLIC;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO PUBLIC;
GRANT SELECT ON departments TO PUBLIC;

INSERT INTO project_assignments (user_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (user_id, task_id) VALUES (1, 2);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'Completed' WHERE project_name = 'User Portal';
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN role_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);

INSERT INTO departments (dept_name, budget, location) VALUES ('Sales', 200000, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Research', 600000, 'Building D');
INSERT INTO departments (dept_name, budget, location) VALUES ('Legal', 100000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('IT Support', 150000, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Maintenance', 80000, 'Building E');

INSERT INTO projects (project_name, status) VALUES ('Training Program', 'Planned');
INSERT INTO projects (project_name, status) VALUES ('Office Renovation', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('Annual Report', 'Planned');
INSERT INTO projects (project_name, status) VALUES ('Marketing Campaign', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Software Update', 'In Progress');

UPDATE projects SET priority_level = 5 WHERE project_name = 'Security Audit';
UPDATE users SET login_attempts = login_attempts + 1 WHERE username = 'new_employee';
UPDATE employee_profiles SET salary = salary + 5000 WHERE job_title = 'Developer';

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(1000);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(150);
ALTER TABLE employee_profiles ALTER COLUMN job_title TYPE VARCHAR(150);

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (6, 'Course Creation', 2, 100);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (7, 'Blueprints', 1, 30);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (8, 'Drafting', 3, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (9, 'Media Ads', 1, 60);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (10, 'Patching', 2, 15);

UPDATE users SET active = FALSE WHERE username = 'old_user_placeholder';
UPDATE departments SET budget = 0 WHERE dept_name = 'Maintenance';
UPDATE projects SET status = 'Completed' WHERE status = 'In Progress' AND deadline < CURRENT_DATE;

GRANT ALL PRIVILEGES ON TABLE users TO CURRENT_USER;
GRANT ALL PRIVILEGES ON TABLE departments TO CURRENT_USER;
GRANT ALL PRIVILEGES ON TABLE projects TO CURRENT_USER;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO CURRENT_USER;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO CURRENT_USER;
GRANT ALL PRIVILEGES ON TABLE employee_profiles TO CURRENT_USER;

INSERT INTO users (username, email) VALUES ('audit_bot', 'audit@internal.system');
INSERT INTO projects (project_name, status) VALUES ('Log Cleanup', 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (11, 'Purge logs', 3, 5);

UPDATE employee_profiles SET performance_rating = 5 WHERE salary > 100000;
UPDATE projects SET priority_level = 2 WHERE status = 'Planned';
UPDATE users SET login_attempts = 0 WHERE login_attempts > 10;

ALTER TABLE users RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN cost_center TO department_code;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO man_hours;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE employee_profiles RENAME COLUMN job_title TO title;

DELETE FROM project_assignments WHERE assignment_date < '2023-01-01';
DELETE FROM project_tasks WHERE project_id = 4;
DELETE FROM projects WHERE status = 'Cancelled';

INSERT INTO departments (name, budget, location) VALUES ('Consulting', 90000, 'Building D');
INSERT INTO projects (project_name, status) VALUES ('Client Presentation', 'Planned');
INSERT INTO users (username, email) VALUES ('guest_user', 'guest@external.com');

UPDATE users SET active = FALSE WHERE email LIKE '%external.com';
UPDATE projects SET status = 'Completed' WHERE project_name LIKE 'Office%';
UPDATE departments SET budget = budget * 0.9 WHERE location = 'Building E';

COMMIT;