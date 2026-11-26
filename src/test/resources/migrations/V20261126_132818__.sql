DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP TABLE IF EXISTS department_log;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS john_doe_user;
DROP ROLE IF EXISTS jane_smith_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE department_log (
    log_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    log_entry TEXT,
    severity INTEGER DEFAULT 1
);

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 3,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES users_system(user_id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER john_doe_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER jane_smith_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_log TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_system TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO john_doe_user;
GRANT analyst_role TO jane_smith_user;

INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Research', 250000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Human Resources', 150000.00);

INSERT INTO users_system (username, email, dept_id) VALUES ('jdoe', 'jdoe@corp.com', 1);
INSERT INTO users_system (username, email, dept_id) VALUES ('jsmith', 'jsmith@corp.com', 2);
INSERT INTO users_system (username, email, dept_id) VALUES ('alice_w', 'alice@corp.com', 1);

INSERT INTO projects (project_name, start_date, lead_id) VALUES ('Cloud Migration', '2024-01-01', 1);
INSERT INTO projects (project_name, start_date, lead_id) VALUES ('AI Research', '2024-02-15', 2);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Principal');

INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) VALUES (1, 'Refactor DB', 1, '2024-12-31', 3);
INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) VALUES (1, 'Update Docs', 2, '2024-06-30', 1);
INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) VALUES (2, 'Train Model', 1, '2024-09-01', 2);

INSERT INTO department_log (dept_id, log_entry, severity) VALUES (1, 'Initialization of project Alpha', 1);
INSERT INTO department_log (dept_id, log_entry, severity) VALUES (2, 'Reviewing research grant', 2);

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE department_log ADD COLUMN created_by VARCHAR(50);

UPDATE users_system SET phone_number = '555-0101' WHERE username = 'jdoe';
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE departments SET office_location = 'Building A' WHERE dept_name = 'Engineering';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE department_log SET created_by = 'admin_system' WHERE log_id = 1;

INSERT INTO users_system (username, email, dept_id, phone_number) VALUES ('bob_t', 'bob@corp.com', 3, '555-0999');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 4, 'Support');
INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to, estimated_hours) VALUES (1, 'Cleanup', 3, '2024-07-01', 4, 10);
INSERT INTO department_log (dept_id, log_entry, severity, created_by) VALUES (3, 'New hire registered', 1, 'hr_system');

CREATE VIEW active_projects AS SELECT project_name, start_date FROM projects WHERE status = 'active';
CREATE VIEW engineering_staff AS SELECT username, email FROM users_system WHERE dept_id = 1;

ANALYZE departments;
ANALYZE users_system;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members;
ANALYZE department_log;

VACUUM departments;
VACUUM users_system;
VACUUM projects;
VACUUM project_tasks;
VACUUM project_members;
VACUUM department_log;