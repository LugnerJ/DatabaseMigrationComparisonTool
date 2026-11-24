REVOKE ALL ON SCHEMA public FROM PUBLIC;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    author_id INTEGER NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE tags (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE post_tags (
    post_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,
    PRIMARY KEY(post_id, tag_id)
);
ALTER TABLE posts ADD CONSTRAINT posts_author_fk FOREIGN KEY(author_id) REFERENCES users(id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE comments ADD CONSTRAINT comments_post_fk FOREIGN KEY(post_id) REFERENCES posts(id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE comments ADD CONSTRAINT comments_author_fk FOREIGN KEY(author_id) REFERENCES users(id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE post_tags ADD CONSTRAINT post_tags_post_fk FOREIGN KEY(post_id) REFERENCES posts(id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE post_tags ADD CONSTRAINT post_tags_tag_fk FOREIGN KEY(tag_id) REFERENCES tags(id) ON DELETE CASCADE ON UPDATE CASCADE;
CREATE INDEX idx_posts_author_id ON posts(author_id);
CREATE INDEX idx_comments_post_id ON comments(post_id);
CREATE INDEX idx_comments_author_id ON comments(author_id);
CREATE INDEX idx_post_tags_tag_id ON post_tags(tag_id);
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT ON TABLE users TO read_only_user;
GRANT ALL PRIVILEGES ON TABLE posts TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE posts TO app_user;
GRANT SELECT ON TABLE posts TO read_only_user;
GRANT ALL PRIVILEGES ON TABLE comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO app_user;
GRANT SELECT ON TABLE comments TO read_only_user;
GRANT ALL PRIVILEGES ON TABLE tags TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tags TO app_user;
GRANT SELECT ON TABLE tags TO read_only_user;
GRANT ALL PRIVILEGES ON TABLE post_tags TO app_admin;
GRANT SELECT, INSERT, DELETE ON TABLE post_tags TO app_user;
GRANT SELECT ON TABLE post_tags TO read_only_user;
GRANT ALL PRIVILEGES ON SEQUENCE users_id_seq TO app_admin;
GRANT SELECT, USAGE ON SEQUENCE users_id_seq TO app_user;
GRANT SELECT, USAGE ON SEQUENCE users_id_seq TO read_only_user;
GRANT ALL PRIVILEGES ON SEQUENCE posts_id_seq TO app_admin;
GRANT SELECT, USAGE ON SEQUENCE posts_id_seq TO app_user;
GRANT SELECT, USAGE ON SEQUENCE posts_id_seq TO read_only_user;
GRANT ALL PRIVILEGES ON SEQUENCE comments_id_seq TO app_admin;
GRANT SELECT, USAGE ON SEQUENCE comments_id_seq TO app_user;
GRANT SELECT, USAGE ON SEQUENCE comments_id_seq TO read_only_user;
GRANT ALL PRIVILEGES ON SEQUENCE tags_id_seq TO app_admin;
GRANT SELECT, USAGE ON SEQUENCE tags_id_seq TO app_user;
GRANT SELECT, USAGE ON SEQUENCE tags_id_seq TO read_only_user;