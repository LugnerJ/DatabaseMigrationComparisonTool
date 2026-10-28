CREATE SCHEMA auth;
CREATE SCHEMA blog;

CREATE TABLE auth.users (
  id serial PRIMARY KEY,
  username text NOT NULL UNIQUE,
  email text NOT NULL UNIQUE,
  password_hash bytea NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE auth.roles (
  id serial PRIMARY KEY,
  name text NOT NULL UNIQUE,
  description text
);

CREATE TABLE auth.user_roles (
  user_id integer NOT NULL,
  role_id integer NOT NULL,
  assigned_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, role_id),
  FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE,
  FOREIGN KEY (role_id) REFERENCES auth.roles(id) ON DELETE CASCADE
);

CREATE TABLE blog.posts (
  id serial PRIMARY KEY,
  author_id integer NOT NULL,
  title text NOT NULL,
  content text NOT NULL,
  published boolean NOT NULL DEFAULT false,
  published_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (author_id) REFERENCES auth.users(id)
);

CREATE TABLE blog.comments (
  id serial PRIMARY KEY,
  post_id integer NOT NULL,
  commenter_id integer NOT NULL,
  comment text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (post_id) REFERENCES blog.posts(id) ON DELETE CASCADE,
  FOREIGN KEY (commenter_id) REFERENCES auth.users(id)
);

CREATE TABLE blog.tags (
  id serial PRIMARY KEY,
  name text NOT NULL UNIQUE
);

CREATE TABLE blog.post_tags (
  post_id integer NOT NULL,
  tag_id integer NOT NULL,
  PRIMARY KEY (post_id, tag_id),
  FOREIGN KEY (post_id) REFERENCES blog.posts(id) ON DELETE CASCADE,
  FOREIGN KEY (tag_id) REFERENCES blog.tags(id) ON DELETE CASCADE
);

CREATE USER blog_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER blog_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER blog_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA auth TO blog_reader, blog_writer;
GRANT USAGE ON SCHEMA blog TO blog_reader, blog_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA auth TO blog_reader;
GRANT SELECT ON auth.users TO blog_writer;
GRANT INSERT, UPDATE ON auth.users TO blog_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA blog TO blog_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA blog TO blog_reader;