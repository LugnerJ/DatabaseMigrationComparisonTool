DROP VIEW IF EXISTS project_task_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS org_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    profile_id UUID PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    bio TEXT,
    avatar_url VARCHAR(512),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_superuser BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE organizations (
    organization_id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    website_url VARCHAR(512),
    logo_url VARCHAR(512),
    tier VARCHAR(50) DEFAULT 'free' NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE org_members (
    organization_id UUID NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    profile_id UUID NOT NULL REFERENCES user_profiles(profile_id) ON DELETE CASCADE,
    role VARCHAR(50) DEFAULT 'member' NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    invited_by UUID REFERENCES user_profiles(profile_id) ON DELETE CASCADE,
    PRIMARY KEY (organization_id, profile_id)
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY,
    organization_id UUID NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planning' NOT NULL,
    start_date TIMESTAMP WITH TIME ZONE,
    end_date TIMESTAMP WITH TIME ZONE,
    budget NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE tasks (
    task_id UUID PRIMARY KEY,
    project_id UUID NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) DEFAULT 'medium' NOT NULL,
    status VARCHAR(50) DEFAULT 'todo' NOT NULL,
    creator_id UUID NOT NULL REFERENCES user_profiles(profile_id) ON DELETE CASCADE,
    assignee_id UUID REFERENCES user_profiles(profile_id) ON DELETE CASCADE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE task_comments (
    comment_id UUID PRIMARY KEY,
    task_id UUID NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    author_id UUID NOT NULL REFERENCES user_profiles(profile_id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    is_edited BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    actor_id UUID REFERENCES user_profiles(profile_id) ON DELETE CASCADE,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE user_profiles ADD COLUMN telephone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE organizations ADD COLUMN billing_address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;

CREATE VIEW project_task_summary AS
SELECT
    p.project_id,
    p.name AS project_name,
    o.name AS organization_name,
    COUNT(t.task_id) AS total_tasks,
    COUNT(CASE WHEN t.status = 'completed' THEN 1 END) AS completed_tasks,
    COUNT(CASE WHEN t.status = 'todo' THEN 1 END) AS todo_tasks,
    COUNT(CASE WHEN t.status = 'in_progress' THEN 1 END) AS in_progress_tasks,
    COALESCE(SUM(t.estimated_hours), 0.0) AS total_estimated_hours,
    COALESCE(SUM(t.actual_hours), 0.0) AS total_actual_hours,
    CASE
        WHEN COUNT(t.task_id) > 0 THEN
            ROUND((COUNT(CASE WHEN t.status = 'completed' THEN 1 END)::numeric / COUNT(t.task_id)::numeric) * 100, 2)
        ELSE 0.0
    END AS calculated_progress
FROM projects p
JOIN organizations o ON p.organization_id = o.organization_id
LEFT JOIN tasks t ON p.project_id = t.project_id
GROUP BY p.project_id, p.name, o.name;

GRANT USAGE ON SCHEMA public TO migration_readonly, migration_readwrite, migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO user_profiles (profile_id, username, email, password_hash, first_name, last_name, bio, is_active, is_superuser, telephone, country)
VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'johndoe', 'john.doe@example.com', 'argon2_hashed_pw_1', 'John', 'Doe', 'Software Engineer', TRUE, FALSE, '+15550199', 'USA'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'janedeer', 'jane.deer@example.com', 'argon2_hashed_pw_2', 'Jane', 'Deer', 'Product Lead', TRUE, FALSE, '+15550198', 'Canada'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'adminuser', 'admin@example.com', 'argon2_hashed_pw_3', 'System', 'Admin', 'Root Operator', TRUE, TRUE, '+15550100', 'Germany');

INSERT INTO organizations (organization_id, name, slug, description, website_url, tier, is_verified, metadata, billing_address)
VALUES
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b11', 'Acme Corporation', 'acme-corp', 'Global leader in anvils', 'https://acme.example.com', 'enterprise', TRUE, '{"industry": "manufacturing", "employee_count": 5000}'::jsonb, '123 Industrial Way, Metropolis'),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b12', 'Initech LLC', 'initech', 'Information technology solutions', 'https://initech.example.com', 'free', FALSE, '{"industry": "software", "employee_count": 40}'::jsonb, '4120 Freemont Ave, Austin');

INSERT INTO org_members (organization_id, profile_id, role, invited_by)
VALUES
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b11', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'admin', NULL),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b11', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'member', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11'),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b12', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'admin', NULL);

INSERT INTO projects (project_id, organization_id, name, description, status, start_date, end_date, budget, metadata, progress_percentage)
VALUES
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c11', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b11', 'Project Roadrunner', 'Catch the elusive bird', 'in_progress', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '90 days', 50000.0000, '{"priority": "high", "department": "R&D"}'::jsonb, 10.00),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c12', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b12', 'TPS Reports Migration', 'Consolidate coversheets', 'planning', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '30 days', 1500.0000, '{"priority": "low", "department": "Compliance"}'::jsonb, 0.00);

INSERT INTO tasks (task_id, project_id, title, description, priority, status, creator_id, assignee_id, estimated_hours, actual_hours, due_date)
VALUES
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380d11', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c11', 'Order giant magnet', 'Acquire super magnet from warehouse', 'high', 'todo', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 12.50, 0.00, CURRENT_TIMESTAMP + INTERVAL '7 days'),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380d12', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c11', 'Setup birdseed trap', 'Place premium birdseed on road', 'medium', 'in_progress', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 4.00, 2.50, CURRENT_TIMESTAMP + INTERVAL '3 days'),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380d13', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c12', 'Design new cover sheet template', 'Standardize spacing and margins', 'low', 'completed', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 8.00, 9.50, CURRENT_TIMESTAMP - INTERVAL '1 days');

INSERT INTO task_comments (comment_id, task_id, author_id, content, is_edited)
VALUES
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380e11', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380d11', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Are we sure the delivery truck can navigate the canyon road?', FALSE),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380e12', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380d11', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Yes, verified route with logistics. It is clear.', TRUE);

INSERT INTO audit_logs (actor_id, action, entity_type, entity_id, old_values, new_values, ip_address, user_agent)
VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'CREATE', 'PROJECT', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c11', '{}'::jsonb, '{"name": "Project Roadrunner", "budget": 50000.00}'::jsonb, '192.168.1.50', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'UPDATE', 'TASK', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380d12', '{"status": "todo"}'::jsonb, '{"status": "in_progress"}'::jsonb, '192.168.1.51', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)');