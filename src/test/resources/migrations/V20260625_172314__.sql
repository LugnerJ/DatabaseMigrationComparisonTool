CREATE USER user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_analytics WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
CREATE SCHEMA analytics;
CREATE TABLE app.users (
    id bigserial PRIMARY KEY,
    username text NOT NULL UNIQUE,
    email text NOT NULL UNIQUE,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.profiles (
    id bigserial PRIMARY KEY,
    user_id bigint NOT NULL,
    full_name text,
    bio text,
    created_at timestamptz NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE TABLE app.posts (
    id bigserial PRIMARY KEY,
    user_id bigint NOT NULL,
    title text NOT NULL,
    content text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE
);
ALTER TABLE app.posts ADD COLUMN status text NOT NULL DEFAULT 'draft';
CREATE INDEX idx_app_posts_user_id ON app.posts(user_id);
CREATE TABLE analytics.events (
    id bigserial PRIMARY KEY,
    event_name text NOT NULL,
    user_id bigint,
    event_timestamp timestamptz NOT NULL DEFAULT now(),
    metadata json
);
CREATE INDEX idx_analytics_events_user_id ON analytics.events(user_id);
CREATE TABLE analytics.post_metrics (
    id bigserial PRIMARY KEY,
    post_id bigint NOT NULL,
    views bigint NOT NULL DEFAULT 0,
    likes bigint NOT NULL DEFAULT 0,
    recorded_at timestamptz NOT NULL DEFAULT now(),
    FOREIGN KEY (post_id) REFERENCES app.posts(id) ON DELETE CASCADE
);
GRANT USAGE ON SCHEMA app TO user_app;
GRANT USAGE ON SCHEMA analytics TO user_analytics;
GRANT USAGE ON SCHEMA app, analytics TO user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO user_app;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app TO user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO user_analytics;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA analytics TO user_analytics;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO user_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO user_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO user_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics TO user_admin;