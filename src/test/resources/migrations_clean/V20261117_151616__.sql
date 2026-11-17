DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data VARCHAR(1000)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location_code VARCHAR(10)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    role_title VARCHAR(100),
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assignment_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_mem FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    CONSTRAINT fk_proj_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_task FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON department_staff TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON users TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, profile_data) VALUES ('manager_one', 'manager1@example.com', 'Senior Project Manager');
INSERT INTO users (username, email, profile_data) VALUES ('analyst_one', 'analyst1@example.com', 'Lead Data Analyst');

INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Data Science', 'DS-01');

INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (1, 1, 'Manager');
INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (2, 3, 'Analyst');

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('AI Optimization', 75000.00, 'planned');

INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 3);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Refactor legacy database', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Train neural network', 2, 3);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Write migration script', 3, 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE department_staff ADD COLUMN salary_grade INTEGER DEFAULT 1;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE status = 'active';
UPDATE project_tasks SET priority = 1 WHERE priority > 1;

INSERT INTO users (username, email, profile_data) VALUES ('intern_dev', 'intern@example.com', 'Junior Developer');
INSERT INTO projects (project_name, budget) VALUES ('Documentation Project', 5000.00);
INSERT INTO project_tasks (project_id, task_description) VALUES (3, 'Write API docs');

COMMIT;