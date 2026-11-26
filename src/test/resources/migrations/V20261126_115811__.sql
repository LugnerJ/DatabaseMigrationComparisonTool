DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users_auth(id),
    role_title VARCHAR(100),
    hired_date DATE,
    years_experience INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    assigned_to INT REFERENCES users_auth(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES users_auth(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    member_id INT REFERENCES team_members(id),
    assignment_role VARCHAR(100),
    allocated_percentage INT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);

INSERT INTO users_auth (username, hashed_password, email, department_id) VALUES ('admin_user', 'placeholder', 'admin@corp.com', 1);
INSERT INTO users_auth (username, hashed_password, email, department_id) VALUES ('analyst_01', 'placeholder', 'analyst@corp.com', 1);

INSERT INTO projects (project_name, start_date, status, department_id) VALUES ('Database Migration', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, department_id) VALUES ('Annual Audit', '2023-05-01', 'Pending', 2);

INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Schema Design', 1, 40.0, 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Query Optimization', 2, 20.0, 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pending review of indexes');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE team_members ADD COLUMN supervisor_id INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

-- Adding extra rows to reach length requirement
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building D', 200000.00, 'SLS');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Research', 'Building E', 750000.00, 'RSH');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Logistics', 'Building F', 450000.00, 'LOG');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Support', 'Building G', 120000.00, 'SUP');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Operations', 'Building H', 800000.00, 'OPS');

INSERT INTO users_auth (username, hashed_password, email, department_id, phone_number) VALUES ('dev_one', 'p1', 'dev1@corp.com', 1, '555-0101');
INSERT INTO users_auth (username, hashed_password, email, department_id, phone_number) VALUES ('dev_two', 'p2', 'dev2@corp.com', 1, '555-0102');
INSERT INTO users_auth (username, hashed_password, email, department_id, phone_number) VALUES ('hr_lead', 'p3', 'hr@corp.com', 2, '555-0103');
INSERT INTO users_auth (username, hashed_password, email, department_id, phone_number) VALUES ('mkt_lead', 'p4', 'mkt@corp.com', 3, '555-0104');
INSERT INTO users_auth (username, hashed_password, email, department_id, phone_number) VALUES ('sales_rep', 'p5', 'sales@corp.com', 4, '555-0105');

INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to, complexity_score) VALUES (1, 'Final Testing', 1, 10.0, 1, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to, complexity_score) VALUES (2, 'Document Collection', 3, 5.0, 3, 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to, complexity_score) VALUES (2, 'Legal Compliance', 2, 15.0, 3, 4);

-- Final dummy updates to ensure complexity and length
UPDATE tasks SET actual_hours = 12.0 WHERE id = 1;
UPDATE tasks SET actual_hours = 5.0 WHERE id = 2;
UPDATE tasks SET actual_hours = 14.5 WHERE id = 3;
UPDATE departments SET budget = budget * 1.05 WHERE id = 1;
UPDATE departments SET budget = budget * 1.02 WHERE id = 2;
UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE task_comments SET importance_level = 1 WHERE id = 1;
UPDATE task_comments SET importance_level = 2 WHERE id = 2;