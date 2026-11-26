DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, email, first_name, last_name, department_id, bio) 
VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1, 'Senior Software Engineer');
INSERT INTO users (username, email, first_name, last_name, department_id, bio) 
VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1, 'Systems Architect');

INSERT INTO projects (title, description, budget, manager_id) 
VALUES ('Database Migration', 'Migrate legacy data', 50000.00, 1);

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Data Validation', 2, 20);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');

CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_user ON project_tasks(assigned_to);

UPDATE users SET bio = 'Updated bio for testing' WHERE username = 'jdoe';
UPDATE projects SET budget = 55000.00 WHERE title = 'Database Migration';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Schema Design';

INSERT INTO users (username, email, first_name, last_name, department_id) 
VALUES ('bwayne', 'bwayne@example.com', 'Bruce', 'Wayne', 2);
INSERT INTO users (username, email, first_name, last_name, department_id) 
VALUES ('ckent', 'ckent@example.com', 'Clark', 'Kent', 3);

INSERT INTO projects (title, description, budget, manager_id) VALUES ('Global Expansion', 'Scale to international markets', 1000000.00, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Market Analysis', 3, 80);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Analyst');

DELETE FROM project_tasks WHERE id = 2;
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Market Research', 3, 100);

UPDATE departments SET name = 'Research and Development' WHERE code = 'ENG';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'bwayne';

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Final QA', 2, 30);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Consultant');

INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
UPDATE users SET department_id = 4 WHERE username = 'bwayne';

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Financial Audit', 3, 50);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planning';

UPDATE projects SET status = 'active' WHERE title = 'Database Migration';
UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE users SET phone_number = '555-0102' WHERE id = 2;
UPDATE users SET phone_number = '555-0103' WHERE id = 3;
UPDATE users SET phone_number = '555-0104' WHERE id = 4;

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Documentation', 1, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Budget Review', 4, 20);

UPDATE projects SET budget = 1200000.00 WHERE id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Market Research';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Observer');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Security Audit', 2, 25);

UPDATE users SET bio = 'Project Manager for Finance' WHERE id = 4;
UPDATE departments SET is_active = FALSE WHERE code = 'MKT';

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Tax Filing', 4, 15);
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Financial Audit';

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'User Training', 1, 10);
UPDATE projects SET end_date = '2025-12-31' WHERE id = 1;

COMMIT;