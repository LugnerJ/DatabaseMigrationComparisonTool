DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS posts_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_reader;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    user_id BIGINT PRIMARY KEY REFERENCES app_users(id) ON DELETE CASCADE,
    bio TEXT,
    website VARCHAR(255),
    avatar_url VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_id BIGINT REFERENCES categories(id) ON DELETE RESTRICT
);

CREATE TABLE posts (
    id BIGSERIAL PRIMARY KEY,
    author_id BIGINT NOT NULL REFERENCES app_users(id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES categories(id) ON DELETE RESTRICT,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    content TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    views INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
    id BIGSERIAL PRIMARY KEY,
    post_id BIGINT NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES app_users(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tags (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE posts_tags (
    post_id BIGINT NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES tags(id) ON DELETE CASCADE,
    PRIMARY KEY (post_id, tag_id)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    row_id BIGINT,
    old_values JSONB,
    new_values JSONB,
    performed_by BIGINT REFERENCES app_users(id) ON DELETE RESTRICT,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_users (username, email, password_hash, created_at, status)
SELECT
    'user_account_identifier_' || i || '_' || lower(substring(md5(random()::text) from 1 for 8)) AS username,
    'user_email_address_' || i || '_' || lower(substring(md5(random()::text) from 1 for 8)) || '@domain-name-service-provider.com' AS email,
    md5('highly_secure_salt_' || i || '_password_hash_value') AS password_hash,
    CURRENT_TIMESTAMP - (i || ' days')::INTERVAL - (i * 3 || ' hours')::INTERVAL AS created_at,
    CASE
        WHEN i % 15 = 0 THEN 'suspended'
        WHEN i % 15 = 1 THEN 'pending_verification'
        WHEN i % 15 = 2 THEN 'deactivated'
        ELSE 'active'
    END AS status
FROM generate_series(1, 150) AS i;

INSERT INTO user_profiles (user_id, bio, website, avatar_url, updated_at)
SELECT
    id,
    'Greetings. This is a highly comprehensive and descriptive user biography block written for system user ID number ' || id || '. This bio details the professional background, personal interests, database administrator skills, and deep engineering knowledge of this specific account holder.' AS bio,
    'https://secure-subdomain.web-application-platform.org/profiles/users/' || username || '/home' AS website,
    'https://secure-static-cdn-asset-server.com/images/avatars/user-id-' || id || '-avatar-image-file.png' AS avatar_url,
    created_at + (id || ' hours')::INTERVAL + (id * 2 || ' minutes')::INTERVAL AS updated_at
FROM app_users;

INSERT INTO categories (name, description, parent_id)
VALUES
    ('Enterprise Technology Infrastructure', 'Comprehensive enterprise systems, physical networking, modern cloud-native architectures, containerization, orchestration systems, virtual machines, and infrastructure-as-code patterns.', NULL),
    ('Advanced Database Administration', 'Relational database systems, performance tuning, physical storage layouts, execution plans, indexing strategies, concurrency control mechanisms, and distributed ledger systems.', 1),
    ('PostgreSQL Database Engine', 'Internal mechanics of the PostgreSQL DBMS, MVCC implementation, write-ahead logging details, write-ahead log archiving, checkpointer processes, autovacuum daemon behaviors, and advanced indexing techniques.', 2),
    ('NoSQL Systems and Distributed Cache', 'Non-relational data engines, key-value caches, document stores, wide-column structures, graph processing systems, in-memory caches, and eventual consistency guarantees.', 2),
    ('Software Systems Development', 'Advanced program execution systems, compiling techniques, interpreter architectures, static analysis tools, runtime performance environments, and concurrent multi-threading patterns.', 1),
    ('Productivity and Work Life Balance', 'Methodologies, time-blocking routines, stress management systems, career progression guidelines, work-from-home ergonomics, and engineering culture practices.', NULL);

INSERT INTO posts (author_id, category_id, title, slug, content, status, views, created_at, updated_at)
SELECT
    u.id AS author_id,
    (SELECT id FROM categories WHERE name = 'PostgreSQL Database Engine' LIMIT 1) AS category_id,
    'Comprehensive Exploration of PostgreSQL 16 Performance Enhancements: Series ' || i || ' of ' || u.id AS title,
    'comprehensive-exploration-postgresql-16-performance-enhancements-series-' || i || '-user-' || u.id AS slug,
    'In this extensive documentation and analytical review, we inspect the performance gains, planner changes, parallel processing improvements, and logic adjustments made in the PostgreSQL 16 core database engine release. The research covers detailed benchmark statistics for generation index ' || i || ' created by user ' || u.username || '. Readers will discover optimal tuning rules, query planner behaviors, join reordering algorithms, and partition pruning capabilities.' AS content,
    CASE
        WHEN i % 5 = 0 THEN 'draft'
        WHEN i % 5 = 1 THEN 'under_review'
        ELSE 'published'
    END AS status,
    (i * 1493 + u.id * 31) % 9999 + 100 AS views,
    u.created_at + INTERVAL '2 hours' + (i || ' hours')::INTERVAL AS created_at,
    u.created_at + INTERVAL '6 hours' + (i * 2 || ' hours')::INTERVAL AS updated_at
FROM app_users u
CROSS JOIN generate_series(1, 4) AS i
WHERE u.status = 'active';

INSERT INTO tags (name)
SELECT DISTINCT
    'technology-tag-' || lower(substring(md5(i::text) from 1 for 12)) AS name
FROM generate_series(1, 30) AS i;

INSERT INTO posts_tags (post_id, tag_id)
SELECT
    p.id AS post_id,
    t.id AS tag_id
FROM posts p
CROSS JOIN tags t
WHERE (p.id * 17 + t.id * 23) % 11 = 0;

INSERT INTO comments (post_id, author_id, content, created_at)
SELECT
    p.id AS post_id,
    u.id AS author_id,
    'A comprehensive critique regarding the insights in post "' || p.title || '" written by ' || u.username || '. This article exceptionally covers the complexities of structural indexing, parallel query workers, and relational calculus expressions. I would appreciate more depth on concurrent execution environments.' AS content,
    p.created_at + INTERVAL '1 hour' + (p.id % 5 || ' hours')::INTERVAL AS created_at
FROM posts p
JOIN app_users u ON u.id != p.author_id
WHERE (p.id * 3 + u.id * 7) % 31 = 0
LIMIT 350;

INSERT INTO audit_logs (event_type, table_name, row_id, old_values, new_values, performed_by, performed_at)
SELECT
    'SYSTEM_UPDATE_ACTION' AS event_type,
    'posts_table_schema' AS table_name,
    p.id AS row_id,
    '{"status": "original_draft", "author_notified": false}'::jsonb AS old_values,
    ('{"status": "published_live", "post_identifier": "' || p.slug || '", "views_count": ' || p.views || '}')::jsonb AS new_values,
    p.author_id AS performed_by,
    p.updated_at AS performed_at
FROM posts p
WHERE p.id % 7 = 0;

ALTER TABLE app_users ADD COLUMN last_login_ip VARCHAR(45) DEFAULT '127.0.0.1';
ALTER TABLE app_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en-US';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reader;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;