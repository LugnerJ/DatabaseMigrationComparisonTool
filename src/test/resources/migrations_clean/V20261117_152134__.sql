DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    hired_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, access_level) VALUES ('dev_user', 'dev@corp.com', 5);
INSERT INTO users (username, email, access_level) VALUES ('reporter_user', 'report@corp.com', 2);

INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Data Science', 'DS-02');

INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Platform', 75000.00, 'PLANNING');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE department_staff ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_members ADD COLUMN join_date TIMESTAMP;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_staff_dept ON department_staff(dept_id);

INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Migrate Schema', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (2, 'Design API', 1);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'ACTIVE' WHERE budget > 60000;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;

INSERT INTO department_staff (user_id, dept_id, role_title) VALUES (1, 1, 'Senior Admin');
INSERT INTO department_staff (user_id, dept_id, role_title) VALUES (2, 1, 'Developer');

CREATE INDEX idx_project_name_search ON projects(project_name);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_users_active ON users(is_active);

ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE department_staff ADD COLUMN remote_status BOOLEAN DEFAULT TRUE;

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Contributor');

UPDATE project_tasks SET complexity_score = 5 WHERE priority = 1;
UPDATE projects SET manager_name = 'John Doe' WHERE project_name = 'Migration Alpha';

ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_launch DATE;
ALTER TABLE department_staff ADD COLUMN skills_list TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);

CREATE INDEX idx_dept_division ON departments(division);
CREATE INDEX idx_user_username ON users(username);

INSERT INTO department_staff (user_id, dept_id, role_title) VALUES (3, 2, 'Data Analyst');

UPDATE users SET bio = 'System Administrator for the corporate cloud infrastructure.' WHERE username = 'admin_user';
UPDATE users SET bio = 'Backend developer focused on PostgreSQL migrations.' WHERE username = 'dev_user';

ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN supervisor_id INTEGER;

INSERT INTO project_tasks (project_id, task_description, priority, complexity_score) VALUES (2, 'Unit Testing', 3, 2);

UPDATE projects SET visibility_scope = 'public' WHERE status = 'ACTIVE';

CREATE INDEX idx_projects_visibility ON projects(visibility_scope);
CREATE INDEX idx_tasks_archived ON project_tasks(is_archived);

ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);

UPDATE department_staff SET remote_status = FALSE WHERE role_title = 'Senior Admin';
UPDATE projects SET target_launch = '2025-12-31' WHERE project_name = 'Beta Platform';

ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN issue_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);

COMMIT;