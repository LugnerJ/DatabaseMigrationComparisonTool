DROP VIEW IF EXISTS view_user_productivity;
DROP VIEW IF EXISTS view_project_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS time_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS tenants;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_reporter;
DROP USER IF EXISTS migration_worker;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(63) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    role_name VARCHAR(50) NOT NULL DEFAULT 'viewer',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_app_users_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id) ON DELETE CASCADE,
    CONSTRAINT uq_app_users_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'planning',
    budget NUMERIC(15, 4) DEFAULT 0.0000,
    start_date TIMESTAMP WITH TIME ZONE,
    end_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id) ON DELETE CASCADE
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    status VARCHAR(50) NOT NULL DEFAULT 'todo',
    estimated_hours NUMERIC(6, 2) DEFAULT 0.00,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE
);

CREATE TABLE task_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by BIGINT,
    CONSTRAINT fk_assignments_task FOREIGN KEY (task_id) REFERENCES tasks (task_id) ON DELETE CASCADE,
    CONSTRAINT fk_assignments_user FOREIGN KEY (user_id) REFERENCES app_users (user_id) ON DELETE CASCADE,
    CONSTRAINT fk_assignments_creator FOREIGN KEY (assigned_by) REFERENCES app_users (user_id),
    CONSTRAINT uq_task_user UNIQUE (task_id, user_id)
);

CREATE TABLE time_logs (
    log_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    logged_hours NUMERIC(6, 2) NOT NULL,
    work_date TIMESTAMP WITH TIME ZONE NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_timelogs_task FOREIGN KEY (task_id) REFERENCES tasks (task_id) ON DELETE CASCADE,
    CONSTRAINT fk_timelogs_user FOREIGN KEY (user_id) REFERENCES app_users (user_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    user_id BIGINT,
    action_type VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id BIGINT,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id) ON DELETE CASCADE
);

CREATE VIEW view_project_summary AS
WITH project_hours AS (
    SELECT
        p.project_id,
        COALESCE(SUM(tl.logged_hours), 0.00) AS total_logged_hours,
        COUNT(DISTINCT t.task_id) AS total_tasks,
        COUNT(DISTINCT ta.user_id) AS total_assigned_users
    FROM projects p
    LEFT JOIN tasks t ON p.project_id = t.project_id
    LEFT JOIN task_assignments ta ON t.task_id = ta.task_id
    LEFT JOIN time_logs tl ON t.task_id = tl.task_id
    GROUP BY p.project_id
),
task_status_counts AS (
    SELECT
        p.project_id,
        COUNT(CASE WHEN t.status = 'completed' THEN 1 END) AS completed_tasks,
        COUNT(CASE WHEN t.status = 'in_progress' THEN 1 END) AS active_tasks,
        COUNT(CASE WHEN t.status = 'todo' THEN 1 END) AS pending_tasks
    FROM projects p
    LEFT JOIN tasks t ON p.project_id = t.project_id
    GROUP BY p.project_id
)
SELECT
    p.project_id,
    p.tenant_id,
    tn.tenant_name,
    p.project_name,
    p.status AS project_status,
    p.budget,
    ph.total_logged_hours,
    ph.total_tasks,
    ph.total_assigned_users,
    tsc.completed_tasks,
    tsc.active_tasks,
    tsc.pending_tasks,
    CASE
        WHEN ph.total_tasks = 0 THEN 0.00
        ELSE ROUND((tsc.completed_tasks::NUMERIC / ph.total_tasks::NUMERIC) * 100.00, 2)
    END AS completion_percentage,
    CASE
        WHEN p.end_date IS NULL THEN 'No Deadline'
        WHEN p.end_date < CURRENT_TIMESTAMP AND p.status != 'completed' THEN 'Overdue'
        ELSE 'On Track'
    END AS deadline_status
FROM projects p
JOIN tenants tn ON p.tenant_id = tn.tenant_id
JOIN project_hours ph ON p.project_id = ph.project_id
JOIN task_status_counts tsc ON p.project_id = tsc.project_id;

CREATE VIEW view_user_productivity AS
SELECT
    u.user_id,
    u.tenant_id,
    u.first_name || ' ' || u.last_name AS full_name,
    u.role_name,
    COUNT(DISTINCT ta.task_id) AS assigned_tasks_count,
    COALESCE(SUM(tl.logged_hours), 0.00) AS total_hours_logged,
    AVG(tl.logged_hours) AS average_hours_per_log,
    COUNT(DISTINCT t.project_id) AS active_projects_count,
    MAX(tl.work_date) AS last_active_date,
    CASE
        WHEN SUM(tl.logged_hours) > 160 THEN 'High Performer'
        WHEN SUM(tl.logged_hours) BETWEEN 80 AND 160 THEN 'Standard'
        ELSE 'Underutilized'
    END AS performance_tier
FROM app_users u
LEFT JOIN task_assignments ta ON u.user_id = ta.user_id
LEFT JOIN tasks t ON ta.task_id = t.task_id
LEFT JOIN time_logs tl ON u.user_id = tl.user_id
WHERE u.is_active = TRUE
GROUP BY u.user_id, u.tenant_id, u.first_name, u.last_name, u.role_name;

GRANT ALL PRIVILEGES ON TABLE tenants TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE app_users TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE time_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;
GRANT ALL PRIVILEGES ON view_project_summary TO migration_admin;
GRANT ALL PRIVILEGES ON view_user_productivity TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO migration_worker;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO migration_worker;
GRANT SELECT, INSERT ON TABLE time_logs TO migration_worker;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_worker;
GRANT SELECT ON TABLE app_users TO migration_worker;
GRANT SELECT ON TABLE projects TO migration_worker;

GRANT SELECT ON TABLE tenants TO migration_reporter;
GRANT SELECT ON TABLE app_users TO migration_reporter;
GRANT SELECT ON TABLE projects TO migration_reporter;
GRANT SELECT ON TABLE tasks TO migration_reporter;
GRANT SELECT ON TABLE task_assignments TO migration_reporter;
GRANT SELECT ON TABLE time_logs TO migration_reporter;
GRANT SELECT ON view_project_summary TO migration_reporter;
GRANT SELECT ON view_user_productivity TO migration_reporter;

INSERT INTO tenants (tenant_name, subdomain, is_active)
VALUES
('Acme Corp', 'acme', TRUE),
('Initech LLC', 'initech', TRUE),
('Globex Corporation', 'globex', TRUE),
('Stark Industries', 'stark', TRUE),
('Wayne Enterprises', 'wayne', FALSE);

INSERT INTO app_users (tenant_id, email, password_hash, first_name, last_name, role_name, is_active)
SELECT
    t.tenant_id,
    LOWER(mock_users.first_name) || '.' || LOWER(mock_users.last_name) || '@' || t.subdomain || '.com',
    'd3b07384d113edec49eaa6238ad5ff00',
    mock_users.first_name,
    mock_users.last_name,
    mock_users.role_name,
    mock_users.is_active
FROM (
    VALUES
    ('Acme Corp', 'John', 'Doe', 'admin', TRUE),
    ('Acme Corp', 'Jane', 'Smith', 'manager', TRUE),
    ('Acme Corp', 'Bob', 'Johnson', 'developer', TRUE),
    ('Initech LLC', 'Peter', 'Gibbons', 'developer', TRUE),
    ('Initech LLC', 'Bill', 'Lumbergh', 'manager', TRUE),
    ('Globex Corporation', 'Hank', 'Scorpio', 'admin', TRUE),
    ('Stark Industries', 'Tony', 'Stark', 'admin', TRUE),
    ('Stark Industries', 'Pepper', 'Potts', 'manager', TRUE),
    ('Wayne Enterprises', 'Bruce', 'Wayne', 'admin', FALSE)
) AS mock_users(tenant_name, first_name, last_name, role_name, is_active)
JOIN tenants t ON t.tenant_name = mock_users.tenant_name;

INSERT INTO projects (tenant_id, project_name, description, status, budget, start_date, end_date)
SELECT
    t.tenant_id,
    p_data.project_name,
    p_data.description,
    p_data.status,
    p_data.budget,
    CURRENT_TIMESTAMP - (p_data.days_ago || ' days')::INTERVAL,
    CURRENT_TIMESTAMP + (p_data.days_to_go || ' days')::INTERVAL
FROM (
    VALUES
    ('Acme Corp', 'Project Alpha', 'The first big initiative', 'in_progress', 150000.0000, 30, 60),
    ('Acme Corp', 'Project Beta', 'Secondary research phase', 'planning', 50000.0000, 0, 120),
    ('Initech LLC', 'TPS Reports Automation', 'Updating the system for TPS reports', 'in_progress', 12000.0000, 45, 15),
    ('Globex Corporation', 'Operation Weather Machine', 'Arguably benign global modification', 'in_progress', 99999999.0000, 100, 365),
    ('Stark Industries', 'Arc Reactor Mk2', 'Clean energy grid implementation', 'in_progress', 5000000.0000, 60, 90)
) AS p_data(tenant_name, project_name, description, status, budget, days_ago, days_to_go)
JOIN tenants t ON t.tenant_name = p_data.tenant_name;

INSERT INTO tasks (project_id, task_name, description, priority, status, estimated_hours, due_date)
SELECT
    p.project_id,
    t_data.task_name,
    t_data.description,
    t_data.priority,
    t_data.status,
    t_data.estimated_hours,
    CURRENT_TIMESTAMP + (t_data.due_days || ' days')::INTERVAL
FROM (
    VALUES
    ('Project Alpha', 'Design Architecture', 'Create system diagrams', 'high', 'completed', 40.00, -10),
    ('Project Alpha', 'Database Implementation', 'Write SQL and indexes', 'high', 'in_progress', 24.00, 5),
    ('Project Alpha', 'Frontend Setup', 'Bootstrap SPA app', 'medium', 'todo', 16.00, 12),
    ('TPS Reports Automation', 'Draft Specifications', 'Document cover sheet formats', 'low', 'completed', 10.00, -30),
    ('TPS Reports Automation', 'Build Processor', 'Core engine development', 'high', 'in_progress', 80.00, 10),
    ('Arc Reactor Mk2', 'Stabilize Core', 'Calibrate containment magnetic fields', 'high', 'in_progress', 150.00, 30),
    ('Arc Reactor Mk2', 'Power Grid Hookup', 'Wire directly to NY grid', 'medium', 'todo', 50.00, 45)
) AS t_data(project_name, task_name, description, priority, status, estimated_hours, due_days)
JOIN projects p ON p.project_name = t_data.project_name;

INSERT INTO task_assignments (task_id, user_id, assigned_by)
SELECT
    t.task_id,
    u.user_id,
    (SELECT au.user_id FROM app_users au WHERE au.tenant_id = u.tenant_id AND au.role_name = 'admin' LIMIT 1)
FROM tasks t
JOIN projects p ON t.project_id = p.project_id
JOIN app_users u ON u.tenant_id = p.tenant_id
WHERE
    (t.task_name = 'Design Architecture' AND u.email LIKE 'bob.johnson%') OR
    (t.task_name = 'Database Implementation' AND u.email LIKE 'bob.johnson%') OR
    (t.task_name = 'Build Processor' AND u.email LIKE 'peter.gibbons%') OR
    (t.task_name = 'Stabilize Core' AND u.email LIKE 'tony.stark%');

INSERT INTO time_logs (task_id, user_id, logged_hours, work_date, description)
SELECT
    t.task_id,
    u.user_id,
    log_data.hours,
    CURRENT_TIMESTAMP - (log_data.days_ago || ' days')::INTERVAL,
    log_data.descrip
FROM (
    VALUES
    ('Design Architecture', 'bob.johnson', 8.50, 12, 'Initial whiteboard design session'),
    ('Design Architecture', 'bob.johnson', 7.00, 11, 'Drafting architecture diagrams in Miro'),
    ('Design Architecture', 'bob.johnson', 6.00, 10, 'Review meeting with stakeholders'),
    ('Database Implementation', 'bob.johnson', 4.00, 4, 'Drafted schema migration files'),
    ('Build Processor', 'peter.gibbons', 8.00, 2, 'Spent all day fighting with compiler issues'),
    ('Stabilize Core', 'tony.stark', 12.00, 1, 'Adjusting plasma flux rates in the lab')
) AS log_data(task_name, user_prefix, hours, days_ago, descrip)
JOIN tasks t ON t.task_name = log_data.task_name
JOIN app_users u ON u.email LIKE log_data.user_prefix || '%';

INSERT INTO audit_logs (tenant_id, user_id, action_type, target_table, target_id, old_values, new_values, ip_address, user_agent)
SELECT
    u.tenant_id,
    u.user_id,
    'UPDATE_TASK',
    'tasks',
    t.task_id,
    '{"status": "todo", "priority": "medium"}',
    '{"status": "in_progress", "priority": "high"}',
    '192.168.1.100',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
FROM app_users u
JOIN projects p ON u.tenant_id = p.tenant_id
JOIN tasks t ON t.project_id = p.project_id
WHERE u.role_name = 'admin' AND t.task_name = 'Stabilize Core';