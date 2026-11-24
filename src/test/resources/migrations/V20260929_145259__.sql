DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS billing_records;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users_profile;

DROP ROLE IF EXISTS migration_manager;
DROP ROLE IF EXISTS migration_analyst;
DROP ROLE IF EXISTS migration_readonly;

CREATE ROLE migration_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profile (
    id UUID PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(1024),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    is_staff BOOLEAN DEFAULT FALSE NOT NULL,
    is_superuser BOOLEAN DEFAULT FALSE NOT NULL,
    date_joined TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    lockout_until TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(10) DEFAULT 'en' NOT NULL,
    timezone VARCHAR(50) DEFAULT 'UTC' NOT NULL,
    metadata JSON
);

CREATE TABLE organizations (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    website_url VARCHAR(1024),
    logo_url VARCHAR(1024),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    owner_id UUID NOT NULL REFERENCES users_profile(id),
    subscription_tier VARCHAR(50) DEFAULT 'free' NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    max_projects INTEGER DEFAULT 5 NOT NULL,
    extra_details JSON
);

CREATE TABLE projects (
    id UUID PRIMARY KEY,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planning' NOT NULL,
    is_public BOOLEAN DEFAULT FALSE NOT NULL,
    budget NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by UUID REFERENCES users_profile(id)
);

CREATE TABLE tasks (
    id UUID PRIMARY KEY,
    project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo' NOT NULL,
    priority VARCHAR(50) DEFAULT 'medium' NOT NULL,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    assigned_to UUID REFERENCES users_profile(id),
    created_by UUID NOT NULL REFERENCES users_profile(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE comments (
    id UUID PRIMARY KEY,
    task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    author_id UUID NOT NULL REFERENCES users_profile(id),
    content TEXT NOT NULL,
    is_edited BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE billing_records (
    id UUID PRIMARY KEY,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    billing_status VARCHAR(50) NOT NULL,
    invoice_url VARCHAR(1024),
    paid_at TIMESTAMP WITH TIME ZONE,
    due_date TIMESTAMP WITH TIME ZONE NOT NULL,
    billing_period_start DATE NOT NULL,
    billing_period_end DATE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    actor_id UUID REFERENCES users_profile(id),
    action VARCHAR(100) NOT NULL,
    target_type VARCHAR(100) NOT NULL,
    target_id VARCHAR(255) NOT NULL,
    old_values JSON,
    new_values JSON,
    ip_address VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_manager;
GRANT CONNECT ON DATABASE postgres TO migration_analyst;
GRANT CONNECT ON DATABASE postgres TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_manager;
GRANT USAGE ON SCHEMA public TO migration_analyst;
GRANT USAGE ON SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profile TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE billing_records TO migration_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_manager;

GRANT SELECT ON TABLE users_profile TO migration_analyst;
GRANT SELECT ON TABLE organizations TO migration_analyst;
GRANT SELECT ON TABLE projects TO migration_analyst;
GRANT SELECT, UPDATE ON TABLE tasks TO migration_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO migration_analyst;
GRANT SELECT ON TABLE billing_records TO migration_analyst;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_analyst;

GRANT SELECT ON TABLE users_profile TO migration_readonly;
GRANT SELECT ON TABLE organizations TO migration_readonly;
GRANT SELECT ON TABLE projects TO migration_readonly;
GRANT SELECT ON TABLE tasks TO migration_readonly;
GRANT SELECT ON TABLE comments TO migration_readonly;
GRANT SELECT ON TABLE billing_records TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_manager;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_analyst;

ALTER TABLE users_profile ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;