DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    org_name VARCHAR(255) NOT NULL,
    license_tier VARCHAR(50) DEFAULT 'FREE',
    max_users INTEGER DEFAULT 5,
    is_active BOOLEAN DEFAULT TRUE,
    billing_email VARCHAR(320) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_license_tier CHECK (license_tier IN ('FREE', 'STANDARD', 'ENTERPRISE')),
    CONSTRAINT chk_max_users CHECK (max_users > 0)
);

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id UUID NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'MEMBER',
    is_active BOOLEAN DEFAULT TRUE,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_app_users_org FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
    CONSTRAINT chk_user_role CHECK (role IN ('OWNER', 'ADMIN', 'MEMBER', 'GUEST'))
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id UUID NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(10) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING',
    start_date DATE,
    end_date DATE,
    created_by UUID,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_org FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
    CONSTRAINT fk_projects_creator FOREIGN KEY (created_by) REFERENCES app_users(user_id) ON DELETE CASCADE,
    CONSTRAINT chk_project_status CHECK (status IN ('PLANNING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED')),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);

CREATE TABLE tasks (
    task_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id UUID NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    status VARCHAR(50) DEFAULT 'BACKLOG',
    estimated_hours NUMERIC(5, 2) DEFAULT 0.00,
    actual_hours NUMERIC(5, 2) DEFAULT 0.00,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    CONSTRAINT chk_task_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT chk_task_status CHECK (status IN ('BACKLOG', 'TODO', 'IN_PROGRESS', 'REVIEW', 'DONE')),
    CONSTRAINT chk_hours CHECK (estimated_hours >= 0 AND actual_hours >= 0)
);

CREATE TABLE task_assignments (
    assignment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID NOT NULL,
    user_id UUID NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by UUID,
    role_in_task VARCHAR(50) DEFAULT 'ASSIGNEE',
    CONSTRAINT fk_assignments_task FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
    CONSTRAINT fk_assignments_user FOREIGN KEY (user_id) REFERENCES app_users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_assignments_assigner FOREIGN KEY (assigned_by) REFERENCES app_users(user_id) ON DELETE CASCADE,
    CONSTRAINT chk_role_in_task CHECK (role_in_task IN ('LEAD', 'ASSIGNEE', 'REVIEWER', 'OBSERVER')),
    CONSTRAINT uq_task_user UNIQUE (task_id, user_id)
);

CREATE TABLE task_comments (
    comment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID NOT NULL,
    user_id UUID NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_task FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
    CONSTRAINT fk_comments_user FOREIGN KEY (user_id) REFERENCES app_users(user_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    row_id UUID NOT NULL,
    changed_by UUID,
    old_values TEXT,
    new_values TEXT,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_readonly_user;
GRANT USAGE ON SCHEMA public TO migration_readwrite_user;
GRANT USAGE ON SCHEMA public TO migration_admin_user;

GRANT SELECT ON TABLE organizations TO migration_readonly_user;
GRANT SELECT ON TABLE app_users TO migration_readonly_user;
GRANT SELECT ON TABLE projects TO migration_readonly_user;
GRANT SELECT ON TABLE tasks TO migration_readonly_user;
GRANT SELECT ON TABLE task_assignments TO migration_readonly_user;
GRANT SELECT ON TABLE task_comments TO migration_readonly_user;
GRANT SELECT ON TABLE audit_logs TO migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO migration_readwrite_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_readwrite_user;

GRANT ALL PRIVILEGES ON TABLE organizations TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE app_users TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin_user;

WITH inserted_orgs AS (
    INSERT INTO organizations (org_name, license_tier, max_users, billing_email)
    VALUES 
        ('Acme Corporation Inc.', 'ENTERPRISE', 500, 'billing@' || SUBSTRING('corporation.com' FROM 1 FOR 15)),
        ('Beta Testing Labs', 'STANDARD', 50, 'finance@' || LOWER('BETALABS.ORG')),
        ('Gamma Free Tier Startups', 'FREE', 5, 'admin@' || REPLACE('gamma-start.net', '-', ''))
    RETURNING org_id, org_name, license_tier
),
inserted_users AS (
    INSERT INTO app_users (org_id, first_name, last_name, email, password_hash, role)
    SELECT 
        org_id,
        CASE 
            WHEN license_tier = 'ENTERPRISE' THEN 'John'
            WHEN license_tier = 'STANDARD' THEN 'Jane'
            ELSE 'Bob'
        END,
        CASE 
            WHEN license_tier = 'ENTERPRISE' THEN 'Doe'
            WHEN license_tier = 'STANDARD' THEN 'Smith'
            ELSE 'Builder'
        END,
        LOWER(CASE 
            WHEN license_tier = 'ENTERPRISE' THEN 'john.doe'
            WHEN license_tier = 'STANDARD' THEN 'jane.smith'
            ELSE 'bob.builder'
        END || '@' || REPLACE(org_name, ' ', '') || '.com'),
        'hashed_password_placeholder_using_some_long_salt_value_1234567890',
        CASE 
            WHEN license_tier = 'ENTERPRISE' THEN 'OWNER'
            ELSE 'ADMIN'
        END
    FROM inserted_orgs
    RETURNING user_id, org_id, first_name, role
),
inserted_projects AS (
    INSERT INTO projects (org_id, project_name, project_code, description, budget, status, start_date, end_date, created_by)
    SELECT
        u.org_id,
        'Project Alpha for ' || o.org_name,
        UPPER(SUBSTRING(REPLACE(o.org_name, ' ', ''), 1, 4)) || '01',
        'Comprehensive project plan designed for ' || o.org_name || ' to accomplish high priority tasks with efficient allocation of human resources.',
        CASE 
            WHEN o.license_tier = 'ENTERPRISE' THEN 250000.00
            WHEN o.license_tier = 'STANDARD' THEN 50000.00
            ELSE 1500.00
        END,
        'ACTIVE',
        CURRENT_DATE - INTERVAL '10 days',
        CURRENT_DATE + INTERVAL '90 days',
        u.user_id
    FROM inserted_users u
    JOIN inserted_orgs o ON u.org_id = o.org_id
    RETURNING project_id, org_id, project_name
)
INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours, actual_hours, due_date)
SELECT 
    p.project_id,
    'Initial Setup - ' || p.project_name,
    'Establish the baseline configuration environment, configure deployment pipelines, and verify database connectivity using test suites.',
    'HIGH',
    'IN_PROGRESS',
    40.00,
    12.50,
    CURRENT_TIMESTAMP + INTERVAL '14 days'
FROM inserted_projects p;

UPDATE tasks
SET actual_hours = actual_hours + (estimated_hours * 0.15) + CASE 
        WHEN priority = 'CRITICAL' THEN 5.0
        WHEN priority = 'HIGH' THEN 2.5
        ELSE 1.0
    END,
    status = 'REVIEW',
    updated_at = CURRENT_TIMESTAMP
WHERE status = 'IN_PROGRESS' 
  AND due_date < (CURRENT_TIMESTAMP + INTERVAL '30 days');

UPDATE projects p
SET budget = budget + (
    SELECT COALESCE(SUM(t.estimated_hours * 125.50), 0.00)
    FROM tasks t
    WHERE t.project_id = p.project_id
)
WHERE p.status = 'ACTIVE';

INSERT INTO task_assignments (task_id, user_id, assigned_by, role_in_task)
SELECT 
    t.task_id, 
    u.user_id, 
    p.created_by,
    CASE 
        WHEN u.role = 'OWNER' THEN 'LEAD'::varchar
        ELSE 'ASSIGNEE'::varchar
    END
FROM tasks t
JOIN projects p ON t.project_id = p.project_id
JOIN app_users u ON u.org_id = p.org_id
WHERE NOT EXISTS (
    SELECT 1 FROM task_assignments ta 
    WHERE ta.task_id = t.task_id AND ta.user_id = u.user_id
);

INSERT INTO audit_logs (table_name, action_type, row_id, old_values, new_values)
VALUES (
    'organizations', 
    'INSERT', 
    '00000000-0000-0000-0000-000000000000'::uuid, 
    '{}', 
    '{"system_event": "Migration initialization completed successfully at "}' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS')
);