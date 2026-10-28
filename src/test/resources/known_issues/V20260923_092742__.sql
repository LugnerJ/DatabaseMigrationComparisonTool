CREATE FUNCTION public.safe_cleanup_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_admin';
        EXECUTE 'DROP USER migration_admin';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_readonly') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_readonly';
        EXECUTE 'DROP USER migration_readonly';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_readwrite') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_readwrite';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_readwrite';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_readwrite';
        EXECUTE 'DROP USER migration_readwrite';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.safe_cleanup_roles();

DROP FUNCTION IF EXISTS public.safe_cleanup_roles();

DROP VIEW IF EXISTS project_summary_view;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS metrics;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS attachments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_profiles;
DROP TABLE IF EXISTS organizations;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    website VARCHAR(255),
    tax_identifier VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    max_users INT NOT NULL DEFAULT 100,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_max_users CHECK (max_users > 0),
    CONSTRAINT chk_slug_format CHECK (slug ~ '^[a-z0-9\-]+$')
);

CREATE TABLE app_profiles (
    id BIGSERIAL PRIMARY KEY,
    org_id BIGINT REFERENCES organizations(id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'member',
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_attempts INT NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_failed_attempts CHECK (failed_login_attempts >= 0)
);

CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    owner_id BIGINT REFERENCES app_profiles(id),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'planning',
    budget NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    currency VARCHAR(3) NOT NULL DEFAULT 'USD',
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (budget >= 0.0000),
    CONSTRAINT chk_project_code CHECK (code ~ '^[A-Z0-9_\-]+$')
);

CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    assignee_id BIGINT REFERENCES app_profiles(id),
    reporter_id BIGINT REFERENCES app_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    status VARCHAR(50) NOT NULL DEFAULT 'backlog',
    estimated_hours NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    actual_hours NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_task_hours CHECK (estimated_hours >= 0.00 AND actual_hours >= 0.00),
    CONSTRAINT chk_task_priority CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT chk_task_status CHECK (status IN ('backlog', 'todo', 'in_progress', 'review', 'done'))
);

CREATE TABLE tags (
    id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    name VARCHAR(50) NOT NULL,
    color VARCHAR(7) NOT NULL DEFAULT '#3498db',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_tag_color CHECK (color ~ '^#[0-9a-fA-F]{6}$')
);

CREATE TABLE task_tags (
    task_id BIGINT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES tags(id) ON DELETE CASCADE,
    PRIMARY KEY (task_id, tag_id)
);

CREATE TABLE comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    author_id BIGINT REFERENCES app_profiles(id),
    content TEXT NOT NULL,
    is_edited BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE attachments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    uploader_id BIGINT REFERENCES app_profiles(id),
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(2048) NOT NULL,
    file_size BIGINT NOT NULL,
    mime_type VARCHAR(255) NOT NULL,
    checksum VARCHAR(64),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_file_size CHECK (file_size > 0)
);

CREATE TABLE metrics (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    recorded_date DATE NOT NULL,
    completed_tasks_count INT NOT NULL DEFAULT 0,
    pending_tasks_count INT NOT NULL DEFAULT 0,
    blocked_tasks_count INT NOT NULL DEFAULT 0,
    burn_rate NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    efficiency_ratio NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_counts CHECK (completed_tasks_count >= 0 AND pending_tasks_count >= 0 AND blocked_tasks_count >= 0),
    CONSTRAINT chk_efficiency CHECK (efficiency_ratio >= 0.00)
);

CREATE TABLE audit_trail (
    id BIGSERIAL PRIMARY KEY,
    actor_id BIGINT,
    action_type VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id BIGINT NOT NULL,
    old_state JSONB,
    new_state JSONB,
    client_ip VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_trail ADD COLUMN severity_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE audit_trail ADD CONSTRAINT fk_audit_actor FOREIGN KEY (actor_id) REFERENCES app_profiles(id);

CREATE VIEW project_summary_view AS
SELECT 
    p.id AS project_id,
    p.name AS project_name,
    p.code AS project_code,
    o.name AS organization_name,
    CONCAT(ap.first_name, ' ', ap.last_name) AS owner_name,
    p.budget AS total_budget,
    p.currency AS currency,
    COUNT(t.id) AS total_tasks,
    SUM(CASE WHEN t.status = 'done' THEN 1 ELSE 0 END) AS completed_tasks,
    SUM(CASE WHEN t.status != 'done' THEN 1 ELSE 0 END) AS open_tasks,
    COALESCE(SUM(t.estimated_hours), 0.00) AS total_estimated_hours,
    COALESCE(SUM(t.actual_hours), 0.00) AS total_actual_hours,
    CASE 
        WHEN COALESCE(SUM(t.estimated_hours), 0.00) > 0 
        THEN ROUND((COALESCE(SUM(t.actual_hours), 0.00) / COALESCE(SUM(t.estimated_hours), 0.00)) * 100, 2)
        ELSE 0.00
    END AS budget_hours_utilization_pct
FROM projects p
JOIN organizations o ON p.org_id = o.id
LEFT JOIN app_profiles ap ON p.owner_id = ap.id
LEFT JOIN tasks t ON t.project_id = p.id
GROUP BY p.id, p.name, p.code, o.name, ap.first_name, ap.last_name, p.budget, p.currency;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT ALL ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON project_summary_view TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_profiles TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tags TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_tags TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE attachments TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE metrics TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_trail TO migration_readwrite;
GRANT SELECT ON project_summary_view TO migration_readwrite;

GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;