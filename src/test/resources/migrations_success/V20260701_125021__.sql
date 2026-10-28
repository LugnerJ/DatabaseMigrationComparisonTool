CREATE SCHEMA IF NOT EXISTS app;
CREATE TABLE app.users (
    id BIGSERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.roles (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);
CREATE TABLE app.user_roles (
    user_id BIGINT NOT NULL REFERENCES app.users(id),
    role_id BIGINT NOT NULL REFERENCES app.roles(id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, role_id)
);
CREATE TABLE app.permissions (
    id BIGSERIAL PRIMARY KEY,
    resource TEXT NOT NULL,
    operation TEXT NOT NULL,
    UNIQUE (resource, operation)
);
CREATE TABLE app.role_permissions (
    role_id BIGINT NOT NULL REFERENCES app.roles(id),
    permission_id BIGINT NOT NULL REFERENCES app.permissions(id),
    granted_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (role_id, permission_id)
);
CREATE USER read_app WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER write_app WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA app TO read_app, write_app;
GRANT SELECT ON app.users, app.roles, app.user_roles, app.permissions, app.role_permissions TO read_app;
GRANT INSERT, UPDATE, DELETE ON app.users, app.roles, app.user_roles, app.permissions, app.role_permissions TO write_app;