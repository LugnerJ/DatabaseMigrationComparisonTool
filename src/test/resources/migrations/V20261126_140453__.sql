DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_security;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS read_only_user;

CREATE ROLE analyst_role;
CREATE ROLE read_only_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO read_only_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_security (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    user_id INTEGER REFERENCES users_security(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_user_id INTEGER REFERENCES users_security(user_id),
    deadline TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    achieved_date DATE,
    completion_score FLOAT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    allocation_percentage FLOAT,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users_security ADD COLUMN profile_bio TEXT;
ALTER TABLE users_security ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_pct FLOAT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN rate_per_hour NUMERIC(10, 2);

INSERT INTO departments (dept_name, office_location, budget_allocation, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG');
INSERT INTO departments (dept_name, office_location, budget_allocation, internal_code) VALUES ('Research', 'Building B', 750000.00, 'RES');
INSERT INTO departments (dept_name, office_location, budget_allocation, internal_code) VALUES ('Operations', 'Building C', 300000.00, 'OPS');

INSERT INTO users_security (username, email_address, access_level) VALUES ('jdoe', 'jdoe@corp.com', 5);
INSERT INTO users_security (username, email_address, access_level) VALUES ('asmith', 'asmith@corp.com', 3);
INSERT INTO users_security (username, email_address, access_level) VALUES ('bwayne', 'bwayne@corp.com', 2);

INSERT INTO projects (project_name, start_date, status, estimated_cost) VALUES ('Alpha Bridge', '2023-01-01', 'ACTIVE', 150000.00);
INSERT INTO projects (project_name, start_date, status, estimated_cost) VALUES ('Beta Horizon', '2023-06-15', 'PENDING', 250000.00);

INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Initial Setup', 1);
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Database Schema', 2);
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (2, 'Design Review', 1);

INSERT INTO project_milestones (project_id, milestone_name, completion_score) VALUES (1, 'Prototype Launch', 0.5);
INSERT INTO project_milestones (project_id, milestone_name, completion_score) VALUES (1, 'Beta Release', 0.2);

UPDATE projects SET progress_pct = 25.5 WHERE project_name = 'Alpha Bridge';
UPDATE projects SET progress_pct = 5.0 WHERE project_name = 'Beta Horizon';

UPDATE users_security SET theme_preference = 'DARK' WHERE username = 'jdoe';
UPDATE users_security SET theme_preference = 'LIGHT' WHERE username = 'asmith';

INSERT INTO department_staff (department_id, user_id, role_title) VALUES (1, 1, 'Lead Engineer');
INSERT INTO department_staff (department_id, user_id, role_title) VALUES (2, 2, 'Senior Researcher');

INSERT INTO project_assignments (project_id, staff_id, allocation_percentage) VALUES (1, 1, 100.0);
INSERT INTO project_assignments (project_id, staff_id, allocation_percentage) VALUES (2, 2, 50.0);

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;

UPDATE project_milestones SET complexity_rating = 8 WHERE milestone_id = 1;
UPDATE project_milestones SET complexity_rating = 5 WHERE milestone_id = 2;

UPDATE project_assignments SET hours_logged = 120 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_logged = 45 WHERE assignment_id = 2;

UPDATE project_assignments SET rate_per_hour = 75.00 WHERE assignment_id = 1;
UPDATE project_assignments SET rate_per_hour = 90.00 WHERE assignment_id = 2;

UPDATE departments SET manager_id = 1 WHERE internal_code = 'ENG';
UPDATE departments SET manager_id = 2 WHERE internal_code = 'RES';

COMMIT;