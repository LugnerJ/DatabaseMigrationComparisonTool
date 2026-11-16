DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profile;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS migration_developer;
DROP USER IF EXISTS migration_analyst;

CREATE USER migration_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id BIGSERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(500) UNIQUE,
    tax_identifier VARCHAR(100) NOT NULL UNIQUE,
    website_url VARCHAR(2048),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    annual_budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    employee_count INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT chk_annual_budget CHECK (annual_budget >= 0.00),
    CONSTRAINT chk_employee_count CHECK (employee_count > 0),
    CONSTRAINT chk_website_format CHECK (website_url IS NULL OR website_url LIKE 'http%')
);

CREATE TABLE users_profile (
    profile_id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL,
    first_name VARCHAR(150) NOT NULL,
    last_name VARCHAR(150) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    failed_login_attempts INT NOT NULL DEFAULT 0,
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    last_login_at TIMESTAMP WITH TIME ZONE,
    monthly_salary NUMERIC(12, 2) NOT NULL DEFAULT 3000.00,
    role_level INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_profile_org FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
    CONSTRAINT chk_email_format CHECK (email_address LIKE '%@%.%'),
    CONSTRAINT chk_failed_attempts CHECK (failed_login_attempts >= 0),
    CONSTRAINT chk_monthly_salary CHECK (monthly_salary >= 0.00),
    CONSTRAINT chk_role_level CHECK (role_level BETWEEN 1 AND 10)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL,
    owner_id BIGINT NOT NULL,
    project_title VARCHAR(255) NOT NULL,
    project_description TEXT,
    estimated_cost NUMERIC(15, 2) NOT NULL DEFAULT 5000.00,
    actual_cost NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    start_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_date TIMESTAMP WITH TIME ZONE,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    priority_weight DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    CONSTRAINT fk_projects_org FOREIGN KEY (org_id) REFERENCES organizations(org_id) ON DELETE CASCADE,
    CONSTRAINT fk_projects_owner FOREIGN KEY (owner_id) REFERENCES users_profile(profile_id) ON DELETE CASCADE,
    CONSTRAINT chk_project_costs CHECK (actual_cost >= 0.00 AND estimated_cost >= 0.00),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_status CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    CONSTRAINT chk_priority_weight CHECK (priority_weight >= 0.0 AND priority_weight <= 100.0)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    assignee_id BIGINT,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    difficulty_rating INT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(6, 2) NOT NULL DEFAULT 1.00,
    actual_hours NUMERIC(6, 2) NOT NULL DEFAULT 0.00,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    CONSTRAINT fk_tasks_assignee FOREIGN KEY (assignee_id) REFERENCES users_profile(profile_id),
    CONSTRAINT chk_difficulty CHECK (difficulty_rating BETWEEN 1 AND 5),
    CONSTRAINT chk_hours CHECK (estimated_hours >= 0.00 AND actual_hours >= 0.00),
    CONSTRAINT chk_completion CHECK (
        (is_completed = TRUE AND completion_date IS NOT NULL) OR 
        (is_completed = FALSE AND completion_date IS NULL)
    )
);

CREATE TABLE comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_id BIGINT NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN NOT NULL DEFAULT FALSE,
    last_edited_at TIMESTAMP WITH TIME ZONE,
    sentiment_score DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    CONSTRAINT fk_comments_task FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
    CONSTRAINT fk_comments_author FOREIGN KEY (author_id) REFERENCES users_profile(profile_id) ON DELETE CASCADE,
    CONSTRAINT chk_sentiment CHECK (sentiment_score BETWEEN -1.0 AND 1.0)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action_performed VARCHAR(100) NOT NULL,
    table_affected VARCHAR(100) NOT NULL,
    record_id BIGINT,
    action_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_address_placeholder VARCHAR(45),
    old_values_summary TEXT,
    new_values_summary TEXT,
    execution_duration_ms INT,
    CONSTRAINT fk_audit_logs_user FOREIGN KEY (user_id) REFERENCES users_profile(profile_id)
);

ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(100) DEFAULT 'TEMP_ORG_CODE';
ALTER TABLE users_profile ADD COLUMN secondary_email VARCHAR(320);
ALTER TABLE projects ADD COLUMN calculated_risk_index DOUBLE PRECISION DEFAULT 0.0;

INSERT INTO organizations (org_name, legal_name, tax_identifier, website_url, annual_budget, employee_count, internal_code)
VALUES 
('Acme Corporation', 'Acme Corp International Ltd', 'TX-99882211', 'https://acme.org', 5400000.00, 150, 'ACME-CORP'),
('Initech LLC', 'Initech Software Solutions LLC', 'TX-11223344', 'https://initech.com', 1250000.00, 45, 'INITECH-SW'),
('Umbrella Corp', 'Umbrella Global Pharmaceutics', 'TX-66666666', 'https://umbrella.net', 99000000.00, 1200, 'UMBRELLA-BIO');

INSERT INTO users_profile (org_id, first_name, last_name, email_address, username, password_hash, monthly_salary, role_level)
VALUES 
(1, 'John', 'Doe', 'john.doe@acme.org', 'johndoe', 'argon2id$v=19$m=65536,t=3,p=4$somehash', 4500.00, 5),
(1, 'Jane', 'Smith', 'jane.smith@acme.org', 'janesmith', 'argon2id$v=19$m=65536,t=3,p=4$somehash2', 6200.00, 8),
(2, 'Peter', 'Gibbons', 'peter@initech.com', 'pgibbons', 'argon2id$v=19$m=65536,t=3,p=4$somehash3', 3500.00, 3),
(2, 'Samir', 'Nagheenanajar', 'samir@initech.com', 'samir', 'argon2id$v=19$m=65536,t=3,p=4$somehash4', 4100.00, 4),
(3, 'Albert', 'Wesker', 'albert.wesker@umbrella.net', 'awesker', 'argon2id$v=19$m=65536,t=3,p=4$somehash5', 15000.00, 10);

INSERT INTO projects (org_id, owner_id, project_title, project_description, estimated_cost, actual_cost, start_date, end_date, project_status, priority_weight)
VALUES
(1, 1, 'Project Alpha', 'The primary product migration project for Acme Corp.', 150000.00, 23000.00, CURRENT_TIMESTAMP - INTERVAL '30 days', NULL, 'ACTIVE', 4.5),
(1, 2, 'Project Omega', 'Confidential safety audit and refactoring legacy systems.', 450000.00, 120000.00, CURRENT_TIMESTAMP - INTERVAL '60 days', CURRENT_TIMESTAMP + INTERVAL '120 days', 'ACTIVE', 9.2),
(2, 3, 'Y2K Compliance Audit', 'Ensuring system compliance with updated timezone configurations.', 50000.00, 48000.00, CURRENT_TIMESTAMP - INTERVAL '15 days', CURRENT_TIMESTAMP + INTERVAL '5 days', 'ACTIVE', 7.0),
(3, 5, 'T-Virus Stabilization Phase 4', 'Highly confidential development initiatives.', 9000000.00, 8500000.00, CURRENT_TIMESTAMP - INTERVAL '365 days', NULL, 'ON_HOLD', 10.0);

INSERT INTO tasks (project_id, assignee_id, task_name, task_description, difficulty_rating, estimated_hours, actual_hours, due_date, is_completed, completion_date)
VALUES
(1, 1, 'Database Schema Architecture', 'Design the initial relational tables.', 4, 40.00, 35.50, CURRENT_TIMESTAMP + INTERVAL '5 days', FALSE, NULL),
(1, 2, 'IAM Policy Integration', 'Configure roles and security principles.', 3, 20.00, 20.00, CURRENT_TIMESTAMP - INTERVAL '1 day', TRUE, CURRENT_TIMESTAMP - INTERVAL '1 day'),
(2, 2, 'Risk Analysis Execution', 'Analyze potential security vulnerabilities in old code.', 5, 120.00, 140.00, CURRENT_TIMESTAMP + INTERVAL '30 days', FALSE, NULL),
(3, 3, 'Codebase Scanning', 'Scan all repositories for hardcoded credentials.', 2, 15.00, 18.25, CURRENT_TIMESTAMP - INTERVAL '2 days', TRUE, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(3, 4, 'Compliance Documentation', 'Submit forms and validation reports.', 1, 8.00, 8.00, CURRENT_TIMESTAMP - INTERVAL '5 days', TRUE, CURRENT_TIMESTAMP - INTERVAL '5 days'),
(4, 5, 'Biomaterial Containment Verification', 'Double-check seals on Level 4 chambers.', 5, 500.00, 480.00, CURRENT_TIMESTAMP - INTERVAL '20 days', TRUE, CURRENT_TIMESTAMP - INTERVAL '20 days');

INSERT INTO comments (task_id, author_id, comment_text, sentiment_score)
VALUES
(1, 2, 'Looks solid. Ensure we index foreign keys properly.', 0.85),
(1, 1, 'Agreed. Adding indexes now.', 0.50),
(3, 2, 'The vulnerability level is much higher than expected.', -0.75),
(6, 5, 'Verification succeeded. No leaks detected in current cycle.', 0.90);

INSERT INTO audit_logs (user_id, action_performed, table_affected, record_id, ip_address_placeholder, old_values_summary, new_values_summary, execution_duration_ms)
VALUES
(1, 'INSERT', 'projects', 1, '192.168.1.50', NULL, 'project_title: Project Alpha', 12),
(2, 'UPDATE', 'projects', 2, '192.168.1.51', 'priority_weight: 9.2', 'priority_weight: 10.0', 8),
(5, 'INSERT', 'tasks', 6, '10.0.0.22', NULL, 'task_name: Biomaterial Containment Verification', 45);

UPDATE projects
SET priority_weight = (
    CASE 
        WHEN project_status = 'ACTIVE' THEN (
            SELECT COALESCE(SUM(role_level), 1) * 1.5 
            FROM users_profile 
            WHERE users_profile.org_id = projects.org_id
        ) + (
            SELECT COUNT(*) * 0.5 
            FROM tasks 
            WHERE tasks.project_id = projects.project_id
        )
        WHEN project_status = 'ON_HOLD' THEN 1.0
        ELSE 0.5
    END
) + (
    (estimated_cost - actual_cost) / NULLIF(estimated_cost, 0)
) * 2.0
WHERE org_id IS NOT NULL;

UPDATE projects
SET calculated_risk_index = (
    SELECT COALESCE(AVG(difficulty_rating * (actual_hours / NULLIF(estimated_hours, 0))), 1.0)
    FROM tasks
    WHERE tasks.project_id = projects.project_id
)
WHERE EXISTS (
    SELECT 1 
    FROM tasks 
    WHERE tasks.project_id = projects.project_id
);

UPDATE users_profile
SET monthly_salary = monthly_salary + (
    SELECT COALESCE(SUM(estimated_cost - actual_cost), 0.00) * 0.01
    FROM projects
    WHERE projects.owner_id = users_profile.profile_id
) + (
    CASE 
        WHEN role_level >= 8 THEN 1200.00
        WHEN role_level >= 5 THEN 600.00
        WHEN role_level >= 3 THEN 300.00
        ELSE 100.00
    END
)
WHERE org_id IN (SELECT org_id FROM organizations WHERE is_active = TRUE);

UPDATE audit_logs
SET old_values_summary = CONCAT(
    'Action: ', action_performed, 
    ' | Table: ', table_affected, 
    ' | Executed at: ', TO_CHAR(action_timestamp, 'YYYY-MM-DD HH24:MI:SS TZ'),
    ' | Delay: ', COALESCE(execution_duration_ms::TEXT, 'N/A'), 'ms'
)
WHERE old_values_summary IS NULL;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_developer;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profile TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO migration_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_developer;

GRANT SELECT ON TABLE organizations TO migration_analyst;
GRANT SELECT ON TABLE users_profile TO migration_analyst;
GRANT SELECT ON TABLE projects TO migration_analyst;
GRANT SELECT ON TABLE tasks TO migration_analyst;
GRANT SELECT ON TABLE comments TO migration_analyst;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_analyst;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE organizations_org_id_seq TO migration_developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE users_profile_profile_id_seq TO migration_developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO migration_developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE tasks_task_id_seq TO migration_developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE comments_comment_id_seq TO migration_developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO migration_developer;

GRANT SELECT ON SEQUENCE organizations_org_id_seq TO migration_analyst;
GRANT SELECT ON SEQUENCE users_profile_profile_id_seq TO migration_analyst;
GRANT SELECT ON SEQUENCE projects_project_id_seq TO migration_analyst;
GRANT SELECT ON SEQUENCE tasks_task_id_seq TO migration_analyst;
GRANT SELECT ON SEQUENCE comments_comment_id_seq TO migration_analyst;
GRANT SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_analyst;