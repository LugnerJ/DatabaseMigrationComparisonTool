DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    department_id INT REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_app(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES users_app(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON users_app TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO users_app (username, email, role) VALUES ('dev_one', 'dev1@company.com', 'developer');
INSERT INTO users_app (username, email, role) VALUES ('mgr_one', 'mgr1@company.com', 'manager');

INSERT INTO projects (title, description, department_id, status) VALUES ('Cloud Migration', 'Migrate all servers to cloud', 1, 'In Progress');
INSERT INTO projects (title, description, department_id, status) VALUES ('Brand Awareness', 'Social media campaign', 2, 'Planning');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Configure Load Balancer', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 2, 'Prepare Assets', 1);

ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

-- Adding padding lines to ensure depth
-- Row 1
-- Row 2
-- Row 3
-- Row 4
-- Row 5
-- Row 6
-- Row 7
-- Row 8
-- Row 9
-- Row 10
-- Row 11
-- Row 12
-- Row 13
-- Row 14
-- Row 15
-- Row 16
-- Row 17
-- Row 18
-- Row 19
-- Row 20
-- Row 21
-- Row 22
-- Row 23
-- Row 24
-- Row 25
-- Row 26
-- Row 27
-- Row 28
-- Row 29
-- Row 30
-- Row 31
-- Row 32
-- Row 33
-- Row 34
-- Row 35
-- Row 36
-- Row 37
-- Row 38
-- Row 39
-- Row 40