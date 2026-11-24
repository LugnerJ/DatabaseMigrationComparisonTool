DROP TABLE IF EXISTS analytical_snapshots;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users_profile;

DROP USER IF EXISTS migration_writer_user;
DROP USER IF EXISTS migration_reader_user;

CREATE USER migration_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profile (
    profile_id BIGINT PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    risk_score NUMERIC(5, 2) DEFAULT 0.00,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    CONSTRAINT chk_risk_score CHECK (risk_score >= 0.00 AND risk_score <= 100.00),
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_complex_profile_status CHECK (
        (is_active = TRUE AND risk_score < 90.00) OR
        (is_active = FALSE AND account_balance >= 0.00) OR
        (risk_score = 0.00)
    )
);

CREATE TABLE organizations (
    org_id BIGINT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    slug VARCHAR(100) UNIQUE,
    tier_level INT DEFAULT 1,
    max_users INT DEFAULT 10,
    monthly_budget NUMERIC(15, 2) DEFAULT 5000.00,
    spent_budget NUMERIC(15, 2) DEFAULT 0.00,
    is_verified BOOLEAN DEFAULT FALSE,
    country_code VARCHAR(3) DEFAULT 'USA',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    CONSTRAINT chk_tier_limits CHECK (
        (tier_level = 1 AND max_users <= 10 AND monthly_budget <= 5000.00) OR
        (tier_level = 2 AND max_users <= 100 AND monthly_budget <= 50000.00) OR
        (tier_level = 3 AND max_users <= 1000 AND monthly_budget <= 500000.00) OR
        (tier_level > 3)
    ),
    CONSTRAINT chk_budget_health CHECK (
        spent_budget <= monthly_budget AND
        (monthly_budget - spent_budget) >= (monthly_budget * 0.05)
    )
);

CREATE TABLE projects (
    project_id BIGINT PRIMARY KEY,
    org_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(10) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(20) DEFAULT 'PLANNING',
    is_internal BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    CONSTRAINT fk_project_org FOREIGN KEY (org_id) REFERENCES organizations(org_id),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_cost_variance CHECK (
        estimated_cost IS NULL OR
        actual_cost <= (estimated_cost * 1.50)
    ),
    CONSTRAINT chk_status_rules CHECK (
        (project_status = 'PLANNING' AND actual_cost = 0.00) OR
        (project_status IN ('ACTIVE', 'SUSPENDED', 'COMPLETED', 'CANCELLED'))
    )
);

CREATE TABLE tasks (
    task_id BIGINT PRIMARY KEY,
    project_id BIGINT NOT NULL,
    assigned_user_id BIGINT,
    task_title VARCHAR(255) NOT NULL,
    task_priority INT DEFAULT 1,
    task_weight INT DEFAULT 5,
    progress_percentage NUMERIC(5, 2) DEFAULT 0.00,
    due_date DATE,
    is_archived BOOLEAN DEFAULT FALSE,
    tags VARCHAR(50)[] DEFAULT ARRAY[]::VARCHAR[],
    complexity_multiplier NUMERIC(4, 2) DEFAULT 1.00,
    base_hours NUMERIC(6, 2) DEFAULT 8.00,
    estimated_hours NUMERIC(6, 2) DEFAULT 8.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_user_id) REFERENCES users_profile(profile_id),
    CONSTRAINT chk_task_progress CHECK (progress_percentage >= 0.00 AND progress_percentage <= 100.00),
    CONSTRAINT chk_task_hours CHECK (
        estimated_hours = (base_hours * complexity_multiplier) AND
        estimated_hours > 0
    ),
    CONSTRAINT chk_complex_priority CHECK (
        (task_priority = 1 AND task_weight <= 10) OR
        (task_priority = 2 AND task_weight <= 20) OR
        (task_priority = 3 AND task_weight <= 50) OR
        (task_priority > 3)
    )
);

CREATE TABLE audit_logs (
    log_id BIGINT PRIMARY KEY,
    actor_user_id BIGINT,
    target_entity_type VARCHAR(50) NOT NULL,
    target_entity_id BIGINT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_state JSON,
    new_state JSON,
    ip_address VARCHAR(45) NOT NULL,
    user_agent VARCHAR(512),
    severity_level VARCHAR(10) DEFAULT 'INFO',
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    CONSTRAINT fk_audit_actor FOREIGN KEY (actor_user_id) REFERENCES users_profile(profile_id),
    CONSTRAINT chk_audit_severity CHECK (severity_level IN ('INFO', 'WARNING', 'ERROR', 'CRITICAL')),
    CONSTRAINT chk_audit_action CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'ACCESS'))
);

CREATE TABLE analytical_snapshots (
    snapshot_id BIGINT PRIMARY KEY,
    org_id BIGINT,
    total_projects INT,
    active_projects INT,
    total_estimated_cost NUMERIC(15, 2),
    total_actual_cost NUMERIC(15, 2),
    cost_variance NUMERIC(15, 2),
    efficiency_index NUMERIC(10, 4),
    calculated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

INSERT INTO users_profile (profile_id, username, email, first_name, last_name, birth_date, is_active, risk_score, account_balance)
SELECT
    val AS profile_id,
    'user_system_account_' || val AS username,
    'user_system_account_' || val || '@enterprise-hub.local' AS email,
    CASE
        WHEN val % 4 = 0 THEN 'Jonathan'
        WHEN val % 4 = 1 THEN 'Eleanor'
        WHEN val % 4 = 2 THEN 'Marcus'
        ELSE 'Sophia'
    END AS first_name,
    CASE
        WHEN val % 3 = 0 THEN 'vander Berg'
        WHEN val % 3 = 1 THEN 'O''Connor'
        ELSE 'Al-Fayed'
    END AS last_name,
    CAST('1975-03-15'::date + (val * 25) * INTERVAL '1 day' AS DATE) AS birth_date,
    CASE WHEN val % 15 = 0 THEN FALSE ELSE TRUE END AS is_active,
    CAST((val % 75) + 3.14 AS NUMERIC(5, 2)) AS risk_score,
    CAST((val * 456.78) % 15000.00 AS NUMERIC(12, 2)) AS account_balance
FROM generate_series(1, 100) AS val;

INSERT INTO organizations (org_id, org_name, slug, tier_level, max_users, monthly_budget, spent_budget, is_verified, country_code)
SELECT
    val AS org_id,
    'Global Operations Consortium ' || val AS org_name,
    'goc-tenant-' || val || '-root' AS slug,
    (val % 3) + 1 AS tier_level,
    CASE (val % 3) + 1
        WHEN 1 THEN 10
        WHEN 2 THEN 100
        ELSE 1000
    END AS max_users,
    CASE (val % 3) + 1
        WHEN 1 THEN 5000.00
        WHEN 2 THEN 50000.00
        ELSE 500000.00
    END AS monthly_budget,
    CASE (val % 3) + 1
        WHEN 1 THEN 500.00 * (val % 3)
        WHEN 2 THEN 2500.00 * (val % 5)
        ELSE 8000.00 * (val % 8)
    END AS spent_budget,
    CASE WHEN val % 2 = 0 THEN TRUE ELSE FALSE END AS is_verified,
    CASE
        WHEN val % 3 = 0 THEN 'USA'
        WHEN val % 3 = 1 THEN 'DEU'
        ELSE 'GBR'
    END AS country_code
FROM generate_series(1, 20) AS val;

INSERT INTO projects (project_id, org_id, project_name, project_code, start_date, end_date, estimated_cost, actual_cost, project_status, is_internal, external_reference)
SELECT
    val AS project_id,
    (val % 20) + 1 AS org_id,
    'Project Nexus Core ' || val AS project_name,
    'NEX' || LPAD(val::text, 4, '0') AS project_code,
    CAST('2022-05-10'::date + (val * 12) * INTERVAL '1 day' AS DATE) AS start_date,
    CAST('2024-11-20'::date + (val * 12) * INTERVAL '1 day' AS DATE) AS end_date,
    25000.00 * (val % 8 + 1) AS estimated_cost,
    CASE
        WHEN val % 6 = 0 THEN 0.00
        ELSE 12000.00 * (val % 5)
    END AS actual_cost,
    CASE
        WHEN val % 6 = 0 THEN 'PLANNING'
        WHEN val % 6 = 1 THEN 'ACTIVE'
        WHEN val % 6 = 2 THEN 'SUSPENDED'
        WHEN val % 6 = 3 THEN 'COMPLETED'
        ELSE 'CANCELLED'
    END AS project_status,
    CASE WHEN val % 2 = 0 THEN TRUE ELSE FALSE END AS is_internal,
    'REF-NEXUS-SYS-' || (val * 1103) AS external_reference
FROM generate_series(1, 50) AS val;

INSERT INTO tasks (task_id, project_id, assigned_user_id, task_title, task_priority, task_weight, progress_percentage, due_date, is_archived, tags, complexity_multiplier, base_hours, estimated_hours)
SELECT
    val AS task_id,
    (val % 50) + 1 AS project_id,
    (val % 100) + 1 AS assigned_user_id,
    'Optimize processing pipeline block ' || val AS task_title,
    (val % 3) + 1 AS task_priority,
    CASE (val % 3) + 1
        WHEN 1 THEN 8
        WHEN 2 THEN 18
        ELSE 42
    END AS task_weight,
    CAST((val % 101) AS NUMERIC(5, 2)) AS progress_percentage,
    CAST('2025-02-28'::date + (val * 2) * INTERVAL '1 day' AS DATE) AS due_date,
    CASE WHEN val % 11 = 0 THEN TRUE ELSE FALSE END AS is_archived,
    ARRAY['performance_tuning', 'database_tier_' || (val % 3)]::VARCHAR[] AS tags,
    CAST(1.00 + (val % 4) * 0.25 AS NUMERIC(4, 2)) AS complexity_multiplier,
    CAST(10.00 + (val % 3) * 5.00 AS NUMERIC(6, 2)) AS base_hours,
    CAST((10.00 + (val % 3) * 5.00) * (1.00 + (val % 4) * 0.25) AS NUMERIC(6, 2)) AS estimated_hours
FROM generate_series(1, 150) AS val;

INSERT INTO audit_logs (log_id, actor_user_id, target_entity_type, target_entity_id, action_type, old_state, new_state, ip_address, user_agent, severity_level)
SELECT
    val AS log_id,
    (val % 100) + 1 AS actor_user_id,
    'PROJECT_CHARTER' AS target_entity_type,
    (val % 50) + 1 AS target_entity_id,
    CASE
        WHEN val % 4 = 0 THEN 'INSERT'
        WHEN val % 4 = 1 THEN 'UPDATE'
        WHEN val % 4 = 2 THEN 'DELETE'
        ELSE 'ACCESS'
    END AS action_type,
    CAST('{"entity_identifier": ' || val || ', "historical_snapshot": "STABLE_V1"}' AS JSON) AS old_state,
    CAST('{"entity_identifier": ' || val || ', "historical_snapshot": "REVISED_V2"}' AS JSON) AS new_state,
    '10.250.4.' || (val % 250 + 1) AS ip_address,
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 14_2_1) Engine/' || val AS user_agent,
    CASE
        WHEN val % 4 = 0 THEN 'INFO'
        WHEN val % 4 = 1 THEN 'WARNING'
        WHEN val % 4 = 2 THEN 'ERROR'
        ELSE 'CRITICAL'
    END AS severity_level
FROM generate_series(1, 200) AS val;

INSERT INTO analytical_snapshots (snapshot_id, org_id, total_projects, active_projects, total_estimated_cost, total_actual_cost, cost_variance, efficiency_index, calculated_at)
WITH calculation_cte AS (
    SELECT
        org.org_id AS calculated_org_id,
        COUNT(proj.project_id) AS total_proj_count,
        SUM(CASE WHEN proj.project_status = 'ACTIVE' THEN 1 ELSE 0 END) AS active_proj_count,
        COALESCE(SUM(proj.estimated_cost), 0.00) AS aggregated_est_cost,
        COALESCE(SUM(proj.actual_cost), 0.00) AS aggregated_act_cost,
        (COALESCE(SUM(proj.estimated_cost), 0.00) - COALESCE(SUM(proj.actual_cost), 0.00)) AS variance_result,
        CASE
            WHEN COALESCE(SUM(proj.actual_cost), 0.00) = 0.00 THEN 1.0000
            ELSE CAST(COALESCE(SUM(proj.estimated_cost), 0.00) / COALESCE(SUM(proj.actual_cost), 0.00) AS NUMERIC(10, 4))
        END AS raw_efficiency
    FROM organizations org
    LEFT JOIN projects proj ON org.org_id = proj.org_id
    GROUP BY org.org_id
)
SELECT
    calculated_org_id * 1000 + 500 AS snapshot_id,
    calculated_org_id,
    total_proj_count,
    active_proj_count,
    aggregated_est_cost,
    aggregated_act_cost,
    variance_result,
    raw_efficiency,
    NOW()
FROM calculation_cte;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_writer_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_reader_user;

GRANT SELECT ON TABLE users_profile, organizations, projects, tasks, audit_logs, analytical_snapshots TO migration_reader_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profile, organizations, projects, tasks, audit_logs, analytical_snapshots TO migration_writer_user;