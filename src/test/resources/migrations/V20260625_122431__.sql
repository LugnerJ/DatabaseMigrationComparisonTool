CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS app;
CREATE TABLE app.users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
CREATE TABLE app.profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app.users(id) ON DELETE CASCADE,
    bio TEXT,
    avatar_url TEXT
);
CREATE TABLE app.posts (
    id SERIAL PRIMARY KEY,
    author_id INTEGER NOT NULL REFERENCES app.users(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'draft',
    published_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT posts_status_check CHECK (status IN ('draft','published','archived'))
);
CREATE TABLE app.comments (
    id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL REFERENCES app.posts(id) ON DELETE CASCADE,
    author_id INTEGER NOT NULL REFERENCES app.users(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
CREATE TABLE app.tags (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE app.post_tags (
    post_id INTEGER NOT NULL REFERENCES app.posts(id) ON DELETE CASCADE,
    tag_id INTEGER NOT NULL REFERENCES app.tags(id) ON DELETE CASCADE,
    PRIMARY KEY (post_id, tag_id)
);
CREATE VIEW app.user_activity AS
SELECT u.id AS user_id,
       u.username,
       COUNT(DISTINCT p.id) AS posts_count,
       COUNT(c.id) AS comments_count
FROM app.users u
LEFT JOIN app.posts p ON p.author_id = u.id
LEFT JOIN app.comments c ON c.author_id = u.id
GROUP BY u.id, u.username;
GRANT USAGE ON SCHEMA app TO app_writer, app_reader;
GRANT ALL PRIVILEGES ON SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_admin, app_writer, app_reader;
GRANT SELECT ON app.user_activity TO app_reader;