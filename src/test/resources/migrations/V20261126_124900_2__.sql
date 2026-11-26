DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferences TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE users_metadata TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@company.com');

INSERT INTO projects (owner_id, title, description, status, budget, start_date, end_date, priority) 
VALUES (1, 'Alpha', 'Primary Project', 'active', 50000.00, '2023-01-01', '2024-01-01', 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 2, 'Design Phase', 'Initial architecture design', '2023-06-01', 100);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 2, 'Development Phase', 'Core logic implementation', '2023-09-01', 200);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 1, 'Review Phase', 'Final code review', '2023-10-01', 50);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 1, 'Deployment', 'Production server setup', '2023-11-01', 20);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 2, 'Documentation', 'Writing API docs', '2023-12-01', 30);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 2, 'Bug Fixing', 'Fixing reported issues', '2023-12-15', 40);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 1, 'Final QA', 'Running test suites', '2023-12-20', 10);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 2, 'Performance Tuning', 'Database indexing', '2023-12-25', 15);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 1, 'Client Demo', 'Final presentation', '2023-12-30', 5);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours)
VALUES (1, 1, 'Post-Launch Audit', 'Check system integrity', '2024-01-05', 10);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE users_metadata ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN owner_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_metadata ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_metadata ALTER COLUMN metadata_id SET DEFAULT NEXTVAL('users_metadata_metadata_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT NEXTVAL('projects_project_id_seq');
ALTER TABLE project_tasks ALTER COLUMN task_id SET DEFAULT NEXTVAL('project_tasks_task_id_seq');
ALTER TABLE project_members ALTER COLUMN member_id SET DEFAULT NEXTVAL('project_members_member_id_seq');
ALTER TABLE users ALTER COLUMN user_id SET DEFAULT NEXTVAL('users_user_id_seq')