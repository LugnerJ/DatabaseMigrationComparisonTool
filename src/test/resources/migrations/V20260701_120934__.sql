CREATE SCHEMA app;
CREATE USER readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_loader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app.users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    hashed_password TEXT NOT NULL,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE app.roles (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE app.user_roles (
    user_id INTEGER NOT NULL,
    role_id INTEGER NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES app.roles(id) ON DELETE CASCADE
);
CREATE TABLE app.posts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE TABLE app.comments (
    id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    FOREIGN KEY (post_id) REFERENCES app.posts(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE
);
GRANT USAGE ON SCHEMA app TO readonly, data_loader;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO readonly;
GRANT INSERT, UPDATE, DELETE, SELECT ON ALL TABLES IN SCHEMA app TO data_loader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO data_loader;