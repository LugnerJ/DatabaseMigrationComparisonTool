CREATE SCHEMA app;
CREATE TYPE app.task_status AS ENUM ('todo','in_progress','done');
CREATE TABLE app.users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE app.projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL REFERENCES app.users(id) ,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE app.tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES app.projects(id) ,
    assigned_to INTEGER REFERENCES app.users(id) ,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status app.task_status NOT NULL DEFAULT 'todo',
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE app.comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app.tasks(id) ,
    author_id INTEGER REFERENCES app.users(id) ,
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE app.project_members (
    project_id INTEGER NOT NULL REFERENCES app.projects(id) ,
    user_id INTEGER NOT NULL REFERENCES app.users(id) ,
    role VARCHAR(20) NOT NULL CHECK (role IN ('member','manager','viewer')),
    joined_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, user_id)
);
CREATE INDEX idx_tasks_project_id ON app.tasks(project_id);
CREATE INDEX idx_tasks_status ON app.tasks(status);
CREATE INDEX idx_comments_task_id ON app.comments(task_id);
CREATE VIEW app.active_tasks AS SELECT id, project_id, title, status, due_date, assigned_to FROM app.tasks WHERE status <> 'done';