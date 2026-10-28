DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_write;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_attempts INT NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT username_length_check CHECK (char_length(username) >= 4),
    CONSTRAINT email_format_check CHECK (email LIKE '%@%.%')
);

CREATE TABLE profiles (
    user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(1024),
    birth_date DATE,
    country VARCHAR(100),
    postal_code VARCHAR(20),
    phone_number VARCHAR(30),
    website_url VARCHAR(255),
    metadata JSONB,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT category_slug_length CHECK (char_length(slug) >= 2)
);

CREATE TABLE articles (
    id BIGSERIAL PRIMARY KEY,
    author_id BIGINT NOT NULL REFERENCES users(id),
    category_id INT REFERENCES categories(id) ON DELETE RESTRICT,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    summary TEXT,
    content TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'draft',
    view_count INTEGER NOT NULL DEFAULT 0,
    like_count INTEGER NOT NULL DEFAULT 0,
    allow_comments BOOLEAN NOT NULL DEFAULT TRUE,
    published_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT status_check CHECK (status IN ('draft', 'review', 'published', 'archived')),
    CONSTRAINT view_count_non_negative CHECK (view_count >= 0),
    CONSTRAINT like_count_non_negative CHECK (like_count >= 0)
);

CREATE TABLE comments (
    id BIGSERIAL PRIMARY KEY,
    article_id BIGINT NOT NULL REFERENCES articles(id) ON DELETE CASCADE,
    author_id BIGINT REFERENCES users(id),
    parent_id BIGINT REFERENCES comments(id),
    content TEXT NOT NULL,
    is_approved BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT comment_content_not_empty CHECK (char_length(trim(content)) > 0)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    target_id BIGINT,
    old_data JSONB,
    new_data JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN last_failed_login_at TIMESTAMP WITH TIME ZONE;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_profiles_country ON profiles(country);
CREATE INDEX idx_categories_slug ON categories(slug);
CREATE INDEX idx_articles_slug ON articles(slug);
CREATE INDEX idx_articles_status_published ON articles(status, published_at);
CREATE INDEX idx_comments_article_id ON comments(article_id);
CREATE INDEX idx_comments_parent_id ON comments(parent_id);
CREATE INDEX idx_audit_logs_user_action ON audit_logs(user_id, action_type);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE profiles TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE articles TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO app_read_write;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_read_write;

GRANT SELECT ON TABLE users TO app_read_only;
GRANT SELECT ON TABLE profiles TO app_read_only;
GRANT SELECT ON TABLE categories TO app_read_only;
GRANT SELECT ON TABLE articles TO app_read_only;
GRANT SELECT ON TABLE comments TO app_read_only;

INSERT INTO users (username, email, password_hash, is_active, is_verified) VALUES
('system_root', 'admin@system.local', '$2b$12$ExYmP9hF3W8Uu7Wn1kJuOeb1mC8d9g8h7i6j5k4l3m2n1o0p9q8r', TRUE, TRUE),
('john_doe', 'john.doe@example.com', '$2b$12$ExYmP9hF3W8Uu7Wn1kJuOeb1mC8d9g8h7i6j5k4l3m2n1o0p9q8r', TRUE, TRUE),
('jane_smith', 'jane.smith@example.com', '$2b$12$ExYmP9hF3W8Uu7Wn1kJuOeb1mC8d9g8h7i6j5k4l3m2n1o0p9q8r', TRUE, TRUE),
('editor_bob', 'bob.editor@example.com', '$2b$12$ExYmP9hF3W8Uu7Wn1kJuOeb1mC8d9g8h7i6j5k4l3m2n1o0p9q8r', TRUE, TRUE),
('guest_user', 'guest@example.com', '$2b$12$ExYmP9hF3W8Uu7Wn1kJuOeb1mC8d9g8h7i6j5k4l3m2n1o0p9q8r', TRUE, FALSE);

INSERT INTO profiles (user_id, first_name, last_name, bio, avatar_url, country, metadata, preferred_language) VALUES
(1, 'System', 'Administrator', 'Automated system administration profile.', 'http://assets.local/avatars/sys.png', 'Global', '{"role": "superuser", "managed_by": "kubernetes"}'::jsonb, 'en'),
(2, 'John', 'Doe', 'Software architect, blogger, and technology enthusiast from California.', 'http://assets.local/avatars/john.png', 'United States', '{"interests": ["coding", "architecture", "scaling"]}'::jsonb, 'en'),
(3, 'Jane', 'Smith', 'Data Scientist who loves breaking down complex data sets into simple visual stories.', 'http://assets.local/avatars/jane.png', 'Canada', '{"interests": ["ai", "ml", "r", "python"]}'::jsonb, 'fr'),
(4, 'Robert', 'Bob', 'Senior Content Creator and Editor-in-Chief for our main corporate media portal.', 'http://assets.local/avatars/bob.png', 'United Kingdom', '{"department": "editorial", "tenure_years": 5}'::jsonb, 'en');

INSERT INTO categories (name, slug, description, is_visible) VALUES
('Technology', 'technology', 'Articles and tutorials about modern software developments, architectures, frameworks, and programming languages.', TRUE),
('Data Science', 'data-science', 'Deep dives into AI, Machine Learning, Statistical models, Python, R, and big data pipeline engineering.', TRUE),
('Editorial', 'editorial', 'Corporate announcements, newsletters, team highlights, and industry opinion pieces.', TRUE),
('DevOps & Cloud', 'devops-cloud', 'Kubernetes, Docker, Cloud architecture, Terraform, CI/CD pipelines, and infrastructure as code automation.', TRUE);

INSERT INTO articles (author_id, category_id, title, slug, summary, content, status, view_count, like_count, published_at) VALUES
(2, 1, 'Building Scalable APIs with PostgreSQL 16', 'building-scalable-apis-postgresql-16', 'Learn how to model highly concurrent, resilient database schemes and queries using PostgreSQL 16 core features.', 'PostgreSQL 16 introduces advanced logical replication features, performance improvements for query parallelism, and enhanced monitoring tools. In this article, we walk through building robust, highly concurrent relational schemes with indexes tailored for high read loads.', 'published', 1520, 342, CURRENT_TIMESTAMP - INTERVAL '10 days'),
(3, 2, 'The Rise of Vector Search in Modern Databases', 'the-rise-of-vector-search-modern-databases', 'An analytical study of retrieval-augmented generation and relational databases supporting semantic search.', 'With the rapid expansion of LLMs, database engines are adapting to handle multi-dimensional float arrays representing text embeddings. We review how traditional databases manage high-dimensional vector spaces using HNSW and IVF-Flat indexes.', 'published', 840, 198, CURRENT_TIMESTAMP - INTERVAL '5 days'),
(4, 3, 'Our Vision for the Next Generation Platform', 'our-vision-next-generation-platform', 'A strategic overview of our planned technological migration to containerized microservices and unified state management.', 'As our user base expands globally, our existing monolith architecture reaches its vertical scaling limits. Over the next three quarters, we will decompose stateful services into decoupled gRPC microservices and streamline our automated continuous delivery loops.', 'published', 310, 56, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(2, 4, 'Automating Database Migrations inside Kubernetes', 'automating-database-migrations-kubernetes', 'A detailed architectural pattern on running safe database migrations during GitOps continuous deployments.', 'Managing database schematics in containerized topologies presents continuous deployment challenges. We explore the pattern of executing migration steps inside ephemeral InitContainers or Kubernetes Jobs before new application pods begin routing requests.', 'draft', 0, 0, NULL);

INSERT INTO comments (article_id, author_id, content, is_approved) VALUES
(1, 3, 'This is a fantastic and comprehensive guide! The indexing explanations saved me hours of benchmarking.', TRUE),
(1, 4, 'Great post, John. We should think about incorporating these logical replication tuning tips into our primary cluster next month.', TRUE),
(2, 2, 'Incredibly timely research, Jane. The performance comparison between native relations and dedicated stores is eye-opening.', TRUE);

INSERT INTO audit_logs (user_id, action_type, target_table, target_id, old_data, new_data, ip_address, user_agent) VALUES
(1, 'USER_CREATION', 'users', 1, NULL, '{"username": "system_root", "email": "admin@system.local"}'::jsonb, '127.0.0.1', 'Migration Script Runner v1.0'),
(1, 'USER_CREATION', 'users', 2, NULL, '{"username": "john_doe", "email": "john.doe@example.com"}'::jsonb, '127.0.0.1', 'Migration Script Runner v1.0'),
(2, 'ARTICLE_CREATE', 'articles', 1, NULL, '{"title": "Building Scalable APIs with PostgreSQL 16", "status": "draft"}'::jsonb, '192.168.1.45', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)'),
(2, 'ARTICLE_PUBLISH', 'articles', 1, '{"status": "draft"}'::jsonb, '{"status": "published"}'::jsonb, '192.168.1.45', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)');