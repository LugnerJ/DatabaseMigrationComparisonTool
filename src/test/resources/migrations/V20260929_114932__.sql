DROP VIEW IF EXISTS project_analytics_summary;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    domain VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    tier VARCHAR(50) DEFAULT 'free',
    settings JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) DEFAULT 'member',
    metadata JSONB DEFAULT '{}'::jsonb,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planning',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    target_completion_date DATE,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    reporter_id UUID NOT NULL REFERENCES users(id),
    assignee_id UUID REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'backlog',
    priority VARCHAR(50) DEFAULT 'medium',
    story_points INTEGER DEFAULT 1,
    estimated_hours NUMERIC(6, 2) DEFAULT 0.00,
    actual_hours NUMERIC(6, 2) DEFAULT 0.00,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    author_id UUID NOT NULL REFERENCES users(id),
    body TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_id UUID REFERENCES users(id),
    action_type VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id UUID NOT NULL,
    old_state JSONB,
    new_state JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_size INTEGER NOT NULL,
    mime_type VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE task_attachments ADD CONSTRAINT fk_task_attachments_tasks FOREIGN KEY (task_id) REFERENCES tasks (id) ON DELETE CASCADE;
ALTER TABLE users ADD CONSTRAINT unique_org_email UNIQUE (organization_id, email);
ALTER TABLE organizations ADD COLUMN backup_email VARCHAR(255);

CREATE VIEW project_analytics_summary AS
WITH project_stats AS (
    SELECT
        p.id AS project_id,
        p.name AS project_name,
        p.status AS project_status,
        p.budget AS project_budget,
        COUNT(t.id) AS total_tasks,
        SUM(CASE WHEN t.status = 'completed' THEN 1 ELSE 0 END) AS completed_tasks,
        SUM(CASE WHEN t.status = 'in_progress' THEN 1 ELSE 0 END) AS in_progress_tasks,
        SUM(CASE WHEN t.status = 'backlog' THEN 1 ELSE 0 END) AS backlog_tasks,
        COALESCE(SUM(t.story_points), 0) AS total_story_points,
        COALESCE(SUM(CASE WHEN t.status = 'completed' THEN t.story_points ELSE 0 END), 0) AS completed_story_points,
        COALESCE(SUM(t.estimated_hours), 0.00) AS total_estimated_hours,
        COALESCE(SUM(t.actual_hours), 0.00) AS total_actual_hours,
        AVG(CASE WHEN t.status = 'completed' THEN (t.actual_hours - t.estimated_hours) ELSE NULL END) AS avg_completed_variance,
        MAX(t.due_date) AS latest_task_due_date
    FROM projects p
    LEFT JOIN tasks t ON p.id = t.project_id
    GROUP BY p.id, p.name, p.status, p.budget
),
org_rankings AS (
    SELECT
        o.id AS organization_id,
        o.name AS organization_name,
        o.tier AS organization_tier,
        COUNT(DISTINCT p.id) AS total_projects,
        SUM(p.budget) AS total_org_budget,
        RANK() OVER (PARTITION BY o.tier ORDER BY SUM(p.budget) DESC NULLS LAST) AS tier_budget_rank
    FROM organizations o
    LEFT JOIN projects p ON o.id = p.organization_id
    GROUP BY o.id, o.name, o.tier
)
SELECT
    os.project_id,
    os.project_name,
    os.project_status,
    os.project_budget,
    or_rank.organization_name,
    or_rank.organization_tier,
    or_rank.tier_budget_rank,
    os.total_tasks,
    os.completed_tasks,
    os.in_progress_tasks,
    os.backlog_tasks,
    os.total_story_points,
    os.completed_story_points,
    CASE 
        WHEN os.total_tasks = 0 THEN 0.00
        ELSE ROUND((os.completed_tasks::NUMERIC / os.total_tasks::NUMERIC) * 100, 2)
    END AS task_completion_percentage,
    CASE 
        WHEN os.total_story_points = 0 THEN 0.00
        ELSE ROUND((os.completed_story_points::NUMERIC / os.total_story_points::NUMERIC) * 100, 2)
    END AS story_point_completion_percentage,
    os.total_estimated_hours,
    os.total_actual_hours,
    (os.total_actual_hours - os.total_estimated_hours) AS absolute_hour_variance,
    CASE 
        WHEN os.total_estimated_hours = 0 THEN 0.00
        ELSE ROUND(((os.total_actual_hours - os.total_estimated_hours) / os.total_estimated_hours) * 100, 2)
    END AS percentage_hour_variance,
    UPPER(os.project_status) || ' - ' || 
    CASE 
        WHEN os.total_tasks = 0 THEN 'NO TASKS ASSIGNED'
        WHEN os.completed_tasks = os.total_tasks THEN 'ALL TASKS COMPLETED'
        WHEN os.completed_tasks > 0 THEN 'ACTIVE PROGRESS'
        ELSE 'PLANNING STAGE'
    END AS operational_status_label,
    CASE 
        WHEN os.project_budget = 0 THEN 'NO BUDGET DEFINED'
        WHEN (os.total_actual_hours * 75.00) > os.project_budget THEN 'OVER BUDGET WARNING'
        ELSE 'WITHIN BUDGET LIMITS'
    END AS budget_utilization_status
FROM project_stats os
JOIN projects pr ON os.project_id = pr.id
JOIN org_rankings or_rank ON pr.organization_id = or_rank.organization_id;

INSERT INTO organizations (name, domain, tier, settings)
VALUES 
('Acme Corporation', 'acme.com', 'enterprise', '{"billing_cycle": "monthly", "mfa_required": true}'::jsonb),
('Initech Inc', 'initech.com', 'pro', '{"billing_cycle": "annual", "mfa_required": false}'::jsonb),
('Umbrella Corp', 'umbrella.com', 'free', '{"billing_cycle": "monthly", "mfa_required": false}'::jsonb);

INSERT INTO users (organization_id, email, password_hash, first_name, last_name, role)
SELECT id, 'admin@acme.com', 'hashed_pw_placeholder_1', 'John', 'Doe', 'admin' FROM organizations WHERE domain = 'acme.com';

INSERT INTO users (organization_id, email, password_hash, first_name, last_name, role)
SELECT id, 'developer@initech.com', 'hashed_pwd_placeholder_2', 'Peter', 'Gibbons', 'member' FROM organizations WHERE domain = 'initech.com';

INSERT INTO users (organization_id, email, password_hash, first_name, last_name, role)
SELECT id, 'reporter@umbrella.com', 'hashed_pwd_placeholder_3', 'Alice', 'Smith', 'member' FROM organizations WHERE domain = 'umbrella.com';

INSERT INTO projects (organization_id, name, description, status, budget, target_completion_date, created_by)
SELECT 
    o.id, 
    'Project Phoenix', 
    'A super secret project to revive legacy systems', 
    'active', 
    50000.00, 
    CURRENT_DATE + INTERVAL '90 days',
    u.id
FROM organizations o
JOIN users u ON u.organization_id = o.id
WHERE o.domain = 'acme.com' AND u.email = 'admin@acme.com';

INSERT INTO projects (organization_id, name, description, status, budget, target_completion_date, created_by)
SELECT 
    o.id, 
    'TPS Reports system', 
    'Automated generation of coversheets', 
    'planning', 
    15000.00, 
    CURRENT_DATE + INTERVAL '30 days',
    u.id
FROM organizations o
JOIN users u ON u.organization_id = o.id
WHERE o.domain = 'initech.com' AND u.email = 'developer@initech.com';

INSERT INTO tasks (project_id, reporter_id, assignee_id, title, description, status, priority, story_points, estimated_hours, actual_hours, due_date)
SELECT 
    p.id,
    u.id,
    u.id,
    'Deploy authentication service',
    'Setup authentication layer using modern OAuth standards.',
    'completed',
    'high',
    5,
    12.50,
    14.00,
    CURRENT_TIMESTAMP + INTERVAL '10 days'
FROM projects p
JOIN users u ON p.created_by = u.id
WHERE p.name = 'Project Phoenix';

INSERT INTO tasks (project_id, reporter_id, assignee_id, title, description, status, priority, story_points, estimated_hours, actual_hours, due_date)
SELECT 
    p.id,
    u_rep.id,
    u_dev.id,
    'Fix TPS reports layout mismatch',
    'Verify margins conform to the standard 1-inch requirements.',
    'backlog',
    'low',
    2,
    4.00,
    0.00,
    CURRENT_TIMESTAMP + INTERVAL '15 days'
FROM projects p
JOIN users u_rep ON p.organization_id = u_rep.organization_id
LEFT JOIN users u_dev ON u_dev.email = 'developer@initech.com'
WHERE p.name = 'TPS Reports system' AND u_rep.email = 'developer@initech.com';

INSERT INTO comments (task_id, author_id, body, is_internal)
SELECT t.id, u.id, 'Deployment verification passed successfully.', true
FROM tasks t
JOIN users u ON t.assignee_id = u.id
WHERE t.title = 'Deploy authentication service';

INSERT INTO audit_logs (actor_id, action_type, entity_type, entity_id, old_state, new_state, ip_address, user_agent)
SELECT 
    u.id, 
    'PROJECT_CREATED', 
    'projects', 
    p.id, 
    '{}'::jsonb, 
    '{"name": "Project Phoenix"}'::jsonb, 
    '10.0.0.12', 
    'Mozilla/5.0'
FROM projects p
JOIN users u ON p.created_by = u.id
WHERE p.name = 'Project Phoenix';

GRANT USAGE ON SCHEMA public TO app_reporter, app_developer, app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;