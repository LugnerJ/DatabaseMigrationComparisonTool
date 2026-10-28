CREATE SCHEMA app;
CREATE TYPE app.user_status AS ENUM ('active','inactive','banned');
CREATE TABLE app.users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  status app.user_status NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.posts (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES app.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  content TEXT,
  is_published BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.comments (
  id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES app.posts(id) ON DELETE CASCADE,
  user_id INTEGER REFERENCES app.users(id),
  content TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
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
CREATE INDEX idx_posts_user_id ON app.posts(user_id);
CREATE INDEX idx_comments_post_id ON app.comments(post_id);
CREATE INDEX idx_comments_user_id ON app.comments(user_id);
CREATE USER app_user PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA app TO app_user;
GRANT USAGE ON SCHEMA app TO app_admin;
GRANT USAGE ON TYPE app.user_status TO app_user;
GRANT USAGE ON TYPE app.user_status TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.posts TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.tags TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.post_tags TO app_user;
GRANT ALL PRIVILEGES ON SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app TO app_admin;