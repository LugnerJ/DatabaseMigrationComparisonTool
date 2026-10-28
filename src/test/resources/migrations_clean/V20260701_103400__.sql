CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS app;
ALTER SCHEMA app OWNER TO app_admin;
CREATE TABLE app.users (
    id bigserial PRIMARY KEY,
    username text NOT NULL UNIQUE,
    email text NOT NULL UNIQUE,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.projects (
    id bigserial PRIMARY KEY,
    name text NOT NULL,
    description text,
    owner_id bigint NOT NULL REFERENCES app.users(id) ON DELETE CASCADE,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.tasks (
    id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES app.projects(id) ON DELETE CASCADE,
    title text NOT NULL,
    description text,
    status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','in_progress','completed')),
    assigned_to bigint REFERENCES app.users(id) ON DELETE CASCADE,
    created_at timestamptz NOT NULL DEFAULT now(),
    due_date date
);
CREATE TABLE app.project_members (
    project_id bigint NOT NULL REFERENCES app.projects(id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES app.users(id) ON DELETE CASCADE,
    role text NOT NULL DEFAULT 'member' CHECK (role IN ('member','manager')),
    joined_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id,user_id)
);
CREATE INDEX idx_tasks_status ON app.tasks(status);
CREATE INDEX idx_tasks_assigned_to ON app.tasks(assigned_to);
CREATE INDEX idx_project_members_role ON app.project_members(role);
GRANT ALL PRIVILEGES ON SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_admin;
GRANT USAGE ON SCHEMA app TO app_developer;
GRANT SELECT,INSERT,UPDATE,DELETE ON app.projects TO app_developer;
GRANT SELECT,INSERT,UPDATE,DELETE ON app.tasks TO app_developer;
GRANT SELECT,INSERT,UPDATE,DELETE ON app.project_members TO app_developer;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA app TO app_developer;
GRANT USAGE ON SCHEMA app TO app_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_viewer;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA app TO app_viewer;