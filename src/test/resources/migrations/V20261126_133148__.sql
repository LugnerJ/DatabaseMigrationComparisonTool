DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(id),
    status VARCHAR(50) DEFAULT 'planned',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users_profiles(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE users_profiles TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_tasks TO app_readonly;
GRANT SELECT ON TABLE task_comments TO app_readonly;
GRANT SELECT ON TABLE project_assignments TO app_readonly;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users_profiles (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO users_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, description, budget, owner_id) VALUES ('Cloud Migration', 'Migrate to AWS', 50000.00, 1);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Q4 Campaign', 'Marketing blitz', 25000.00, 3);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('HR Automation', 'New payroll software', 15000.00, 4);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Setup VPC', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Migrate DB', 4, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Design Banners', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (3, 'Collect Requirements', 2, 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Almost ready to deploy');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Still configuring security groups');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Data migration scheduled for Friday');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Colors look great');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Need to contact finance for budget');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50) DEFAULT 'UNKNOWN';
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20) DEFAULT '0000';
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2) DEFAULT 0.00;