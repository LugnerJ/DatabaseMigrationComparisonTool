CREATE SCHEMA app;
CREATE USER app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
REVOKE ALL ON SCHEMA public FROM PUBLIC;
CREATE TABLE app.users (
    id serial PRIMARY KEY,
    username varchar(50) NOT NULL UNIQUE,
    email varchar(100) NOT NULL UNIQUE,
    password_hash varchar(255) NOT NULL,
    created_at timestamp WITHOUT time zone NOT NULL DEFAULT now(),
    last_login timestamp WITHOUT time zone
);
CREATE TABLE app.projects (
    id serial PRIMARY KEY,
    owner_id integer NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    created_at timestamp WITHOUT time zone NOT NULL DEFAULT now(),
    updated_at timestamp WITHOUT time zone,
    FOREIGN KEY (owner_id) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE TABLE app.tags (
    id serial PRIMARY KEY,
    name varchar(50) NOT NULL UNIQUE
);
CREATE TABLE app.project_tags (
    project_id integer NOT NULL,
    tag_id integer NOT NULL,
    PRIMARY KEY (project_id, tag_id),
    FOREIGN KEY (project_id) REFERENCES app.projects(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES app.tags(id) ON DELETE CASCADE
);
CREATE TABLE app.tasks (
    id serial PRIMARY KEY,
    project_id integer NOT NULL,
    assigned_to integer,
    title varchar(150) NOT NULL,
    description text,
    status varchar(20) NOT NULL DEFAULT 'open',
    priority integer NOT NULL DEFAULT 3,
    due_date date,
    created_at timestamp WITHOUT time zone NOT NULL DEFAULT now(),
    updated_at timestamp WITHOUT time zone,
    FOREIGN KEY (project_id) REFERENCES app.projects(id) ON DELETE CASCADE,
    FOREIGN KEY (assigned_to) REFERENCES app.users(id)
);
CREATE TABLE app.attachments (
    id serial PRIMARY KEY,
    task_id integer NOT NULL,
    file_path varchar(255) NOT NULL,
    uploaded_by integer NOT NULL,
    uploaded_at timestamp WITHOUT time zone NOT NULL DEFAULT now(),
    FOREIGN KEY (task_id) REFERENCES app.tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (uploaded_by) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE TABLE app.comments (
    id serial PRIMARY KEY,
    task_id integer NOT NULL,
    author_id integer NOT NULL,
    content text NOT NULL,
    created_at timestamp WITHOUT time zone NOT NULL DEFAULT now(),
    FOREIGN KEY (task_id) REFERENCES app.tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE INDEX idx_tasks_status ON app.tasks(status);
CREATE INDEX idx_tasks_priority ON app.tasks(priority);
CREATE INDEX idx_comments_task_id ON app.comments(task_id);
CREATE INDEX idx_attachments_task_id ON app.attachments(task_id);
CREATE VIEW app.project_overview AS
    SELECT p.id AS project_id,
           p.name,
           u.username AS owner,
           COUNT(t.id) AS task_count
    FROM app.projects p
    LEFT JOIN app.users u ON p.owner_id = u.id
    LEFT JOIN app.tasks t ON t.project_id = p.id
    GROUP BY p.id, u.username;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_admin, app_writer, app_readonly;
GRANT CREATE ON SCHEMA app TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_admin, app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_admin, app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT SELECT ON app.project_overview TO app_admin, app_writer, app_readonly;