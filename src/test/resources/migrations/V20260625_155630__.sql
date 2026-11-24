CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SEQUENCE users_id_seq START 1;
CREATE TABLE users (
    id bigint PRIMARY KEY DEFAULT nextval('users_id_seq'),
    username varchar(50) NOT NULL UNIQUE,
    email varchar(255) NOT NULL UNIQUE,
    password_hash varchar(255) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE SEQUENCE categories_id_seq START 1;
CREATE TABLE categories (
    id bigint PRIMARY KEY DEFAULT nextval('categories_id_seq'),
    name varchar(100) NOT NULL UNIQUE,
    description text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE SEQUENCE posts_id_seq START 1;
CREATE TABLE posts (
    id bigint PRIMARY KEY DEFAULT nextval('posts_id_seq'),
    user_id bigint NOT NULL,
    category_id bigint NOT NULL,
    title varchar(200) NOT NULL,
    content text NOT NULL,
    published boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
);
CREATE SEQUENCE comments_id_seq START 1;
CREATE TABLE comments (
    id bigint PRIMARY KEY DEFAULT nextval('comments_id_seq'),
    post_id bigint NOT NULL,
    user_id bigint NOT NULL,
    content text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE SEQUENCE tags_id_seq START 1;
CREATE TABLE tags (
    id bigint PRIMARY KEY DEFAULT nextval('tags_id_seq'),
    name varchar(50) NOT NULL UNIQUE
);
CREATE TABLE post_tags (
    post_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    PRIMARY KEY (post_id, tag_id),
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);
CREATE INDEX idx_posts_user_id ON posts(user_id);
CREATE INDEX idx_posts_category_id ON posts(category_id);
CREATE INDEX idx_comments_post_id ON comments(post_id);
REVOKE ALL ON SCHEMA public FROM public;
GRANT USAGE ON SCHEMA public TO app_user, app_readonly, app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE users_id_seq, categories_id_seq, posts_id_seq, comments_id_seq, tags_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq, categories_id_seq, posts_id_seq, comments_id_seq, tags_id_seq TO app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users, categories, posts, comments, tags, post_tags TO app_user;
GRANT SELECT ON users, categories, posts, comments, tags, post_tags TO app_readonly;