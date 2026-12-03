CREATE USER app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
CREATE TABLE app.users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(60) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
CREATE TABLE app.posts (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  title VARCHAR(200) NOT NULL,
  content TEXT NOT NULL,
  published BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE TABLE app.comments (
  id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  FOREIGN KEY (post_id) REFERENCES app.posts(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE
);
CREATE TABLE app.tags (
  id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE app.post_tags (
  post_id INTEGER NOT NULL,
  tag_id INTEGER NOT NULL,
  PRIMARY KEY (post_id, tag_id),
  FOREIGN KEY (post_id) REFERENCES app.posts(id) ON DELETE CASCADE,
  FOREIGN KEY (tag_id) REFERENCES app.tags(id) ON DELETE CASCADE
);
ALTER TABLE app.users OWNER TO app_admin;
ALTER TABLE app.posts OWNER TO app_admin;
ALTER TABLE app.comments OWNER TO app_admin;
ALTER TABLE app.tags OWNER TO app_admin;
ALTER TABLE app.post_tags OWNER TO app_admin;
GRANT USAGE ON SCHEMA app TO app_user;
GRANT USAGE ON SCHEMA app TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app TO app_reader;
CREATE VIEW app.user_post_counts AS
  SELECT u.id AS user_id, u.username, COUNT(p.id) AS post_count
  FROM app.users u
  LEFT JOIN app.posts p ON p.user_id = u.id
  GROUP BY u.id, u.username;
ALTER VIEW app.user_post_counts OWNER TO app_admin;
GRANT SELECT ON app.user_post_counts TO app_user;
GRANT SELECT ON app.user_post_counts TO app_reader;