DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_transactions;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS application_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(500),
    tax_identifier VARCHAR(100) UNIQUE,
    incorporation_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'ACTIVE' CONSTRAINT chk_org_status CHECK (status IN ('ACTIVE', 'SUSPENDED', 'TERMINATED', 'PENDING')),
    website_url VARCHAR(2048),
    support_email VARCHAR(255),
    contact_phone VARCHAR(50),
    currency_code CHAR(3) DEFAULT 'USD',
    max_users INTEGER DEFAULT 10 CONSTRAINT chk_max_users CHECK (max_users > 0 AND max_users <= 100000),
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    system_tier VARCHAR(50) DEFAULT 'STANDARD' CONSTRAINT chk_system_tier CHECK (system_tier IN ('FREE', 'STANDARD', 'ENTERPRISE', 'PLATINUM')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(organization_id),
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(150) NOT NULL,
    last_name VARCHAR(150) NOT NULL,
    middle_name VARCHAR(150),
    date_of_birth DATE,
    gender VARCHAR(50),
    phone_number VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    is_mfa_enabled BOOLEAN DEFAULT FALSE,
    role VARCHAR(50) DEFAULT 'EMPLOYEE' CONSTRAINT chk_user_role CHECK (role IN ('ADMINISTRATOR', 'MANAGER', 'EMPLOYEE', 'CONTRACTOR', 'AUDITOR')),
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    password_changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(organization_id),
    manager_id UUID REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    budget NUMERIC(15, 4) DEFAULT 0.0000 CONSTRAINT chk_project_budget CHECK (budget >= 0.0),
    estimated_cost NUMERIC(15, 4) DEFAULT 0.0000,
    start_date DATE NOT NULL,
    target_end_date DATE,
    actual_end_date DATE,
    priority VARCHAR(20) DEFAULT 'MEDIUM' CONSTRAINT chk_project_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    status VARCHAR(50) DEFAULT 'PLANNING' CONSTRAINT chk_project_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    project_metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_dates CHECK (target_end_date IS NULL OR target_end_date >= start_date),
    CONSTRAINT chk_actual_dates CHECK (actual_end_date IS NULL OR actual_end_date >= start_date)
);

CREATE TABLE tasks (
    task_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id UUID NOT NULL REFERENCES projects(project_id),
    assigned_user_id UUID REFERENCES users(user_id),
    reporter_user_id UUID REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) DEFAULT 'MEDIUM' CONSTRAINT chk_task_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'URGENT')),
    status VARCHAR(50) DEFAULT 'BACKLOG' CONSTRAINT chk_task_status CHECK (status IN ('BACKLOG', 'TODO', 'IN_PROGRESS', 'IN_REVIEW', 'DONE', 'BLOCKED')),
    estimated_hours NUMERIC(6, 2) DEFAULT 0.00 CONSTRAINT chk_est_hours CHECK (estimated_hours >= 0.0),
    actual_hours NUMERIC(6, 2) DEFAULT 0.00 CONSTRAINT chk_act_hours CHECK (actual_hours >= 0.0),
    progress_percentage INTEGER DEFAULT 0 CONSTRAINT chk_progress CHECK (progress_percentage >= 0 AND progress_percentage <= 100),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE financial_transactions (
    transaction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(organization_id),
    project_id UUID REFERENCES projects(project_id),
    user_id UUID REFERENCES users(user_id),
    amount NUMERIC(18, 4) NOT NULL,
    currency CHAR(3) DEFAULT 'USD',
    exchange_rate NUMERIC(12, 6) DEFAULT 1.000000,
    transaction_type VARCHAR(50) NOT NULL CONSTRAINT chk_tx_type CHECK (transaction_type IN ('INCOME', 'EXPENSE', 'TRANSFER', 'TAX', 'REFUND')),
    category VARCHAR(100) NOT NULL,
    payment_method VARCHAR(50),
    transaction_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cleared_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING' CONSTRAINT chk_tx_status CHECK (status IN ('PENDING', 'COMPLETED', 'FAILED', 'REVERSED')),
    reconciled BOOLEAN DEFAULT FALSE,
    invoice_reference VARCHAR(100),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(user_id),
    ip_address VARCHAR(45),
    user_agent TEXT,
    action VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id UUID,
    old_values JSONB,
    new_values JSONB,
    severity VARCHAR(20) DEFAULT 'INFO' CONSTRAINT chk_log_severity CHECK (severity IN ('DEBUG', 'INFO', 'WARNING', 'ERROR', 'CRITICAL')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

WITH seeded_orgs AS (
    INSERT INTO organizations (
        name, legal_name, tax_identifier, incorporation_date, status, website_url, support_email, contact_phone, currency_code, max_users, is_tax_exempt, system_tier
    ) VALUES (
        'Cyberdyne Systems',
        'Cyberdyne Systems Corporation Inc.',
        'TX-99882211-A',
        '1984-01-11'::DATE,
        'ACTIVE',
        'https://' || LOWER(REPLACE('Cyberdyne Systems', ' ', '')) || '.com',
        'support@' || LOWER(REPLACE('Cyberdyne Systems', ' ', '')) || '.com',
        '+1-555-0199',
        'USD',
        500,
        FALSE,
        'ENTERPRISE'
    ), (
        'Tyrell Bio',
        'Tyrell Corporation Biological Division',
        'TX-11223344-B',
        '2019-05-26'::DATE,
        'ACTIVE',
        'https://' || LOWER(REPLACE('Tyrell Bio', ' ', '')) || '.org',
        'info@' || LOWER(REPLACE('Tyrell Bio', ' ', '')) || '.org',
        '+1-555-0200',
        'EUR',
        250,
        TRUE,
        'PLATINUM'
    ), (
        'Acme Corp',
        'Acme Global Trading and Logistics LLC',
        'TX-77332211-C',
        '1940-09-17'::DATE,
        'ACTIVE',
        'https://' || LOWER(REPLACE('Acme Corp', ' ', '')) || '.net',
        'help@' || LOWER(REPLACE('Acme Corp', ' ', '')) || '.net',
        '+1-555-1234',
        'USD',
        50,
        FALSE,
        'STANDARD'
    )
    RETURNING organization_id, name, currency_code
),
seeded_users AS (
    INSERT INTO users (
        organization_id, username, email, password_hash, first_name, last_name, middle_name, date_of_birth, gender, phone_number, is_active, is_mfa_enabled, role
    )
    SELECT
        o.organization_id,
        LOWER(SUBSTRING(o.name FROM 1 FOR 3)) || '_' || LOWER(u.first_name) || '_' || LOWER(u.last_name) AS username,
        LOWER(u.first_name) || '.' || LOWER(u.last_name) || '@' || LOWER(REPLACE(o.name, ' ', '')) || '.com' AS email,
        MD5(o.name || u.first_name || 'iAmAHighlySecure!Password!1') AS password_hash,
        u.first_name,
        u.last_name,
        u.middle_name,
        u.dob::DATE,
        u.gender,
        '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') AS phone_number,
        TRUE,
        u.mfa,
        u.role
    FROM seeded_orgs o
    CROSS JOIN LATERAL (
        VALUES
        ('Sarah', 'Connor', 'Jane', '1965-11-10', 'FEMALE', TRUE, 'ADMINISTRATOR'),
        ('John', 'Connor', 'Jonathan', '1985-02-28', 'MALE', TRUE, 'MANAGER'),
        ('Marcus', 'Wright', NULL, '1975-08-22', 'MALE', FALSE, 'EMPLOYEE'),
        ('Roy', 'Batty', 'Nexus6', '2016-01-08', 'MALE', TRUE, 'ADMINISTRATOR'),
        ('Pris', 'Stratton', 'Nexus6', '2016-02-14', 'FEMALE', FALSE, 'EMPLOYEE'),
        ('Wile', 'Coyote', 'E', '1949-09-17', 'OTHER', FALSE, 'MANAGER')
    ) AS u(first_name, last_name, middle_name, dob, gender, mfa, role)
    WHERE (o.name ILIKE '%Cyberdyne%' AND u.last_name IN ('Connor', 'Wright'))
       OR (o.name ILIKE '%Tyrell%' AND u.last_name IN ('Batty', 'Stratton'))
       OR (o.name ILIKE '%Acme%' AND u.last_name IN ('Coyote'))
    RETURNING user_id, organization_id, username, role
),
seeded_projects AS (
    INSERT INTO projects (
        organization_id, manager_id, name, code, description, budget, estimated_cost, start_date, target_end_date, priority, status, project_metadata
    )
    SELECT
        o.organization_id,
        u.user_id,
        o.name || ' - ' || p.proj_name AS name,
        UPPER(SUBSTRING(o.name FROM 1 FOR 3)) || '-' || p.proj_code AS code,
        p.descr,
        p.budget_val,
        p.budget_val * 0.85,
        CURRENT_DATE - INTERVAL '30 days',
        CURRENT_DATE + INTERVAL '180 days',
        p.priority_level,
        'ACTIVE',
        ('{"category": "' || p.category || '", "compliance": "ISO-27001"}')::jsonb
    FROM seeded_orgs o
    JOIN seeded_users u ON u.organization_id = o.organization_id AND u.role = 'MANAGER'
    CROSS JOIN LATERAL (
        VALUES
        ('Project Skynet Init', 'SKY-01', 'Primary defense network orchestration system initialization and testing.', 15000000.0000, 'HIGH', 'Defense'),
        ('Project Nexus Genesis', 'NEX-01', 'Organic synthetic neural network and biological computing infrastructure expansion.', 25000000.0000, 'CRITICAL', 'Biotech'),
        ('Project Roadrunner Capture', 'RRC-01', 'Deployment of advanced physical capturing tools and high-velocity acceleration units.', 75000.0000, 'LOW', 'Tactical')
    ) AS p(proj_name, proj_code, descr, budget_val, priority_level, category)
    WHERE (o.name ILIKE '%Cyberdyne%' AND p.proj_code = 'SKY-01')
       OR (o.name ILIKE '%Tyrell%' AND p.proj_code = 'NEX-01')
       OR (o.name ILIKE '%Acme%' AND p.proj_code = 'RRC-01')
    RETURNING project_id, organization_id, name
)
INSERT INTO tasks (
    project_id, assigned_user_id, reporter_user_id, title, description, priority, status, estimated_hours, actual_hours, progress_percentage, due_date
)
SELECT
    p.project_id,
    u_assign.user_id,
    u_report.user_id,
    'Setup Phase ' || seq || ' for ' || p.name,
    'Execution of step ' || seq || ' which entails initial requirements analysis, setting up local development clusters, verifying security certificates, and staging build environments.',
    CASE WHEN seq % 3 = 0 THEN 'URGENT' WHEN seq % 3 = 1 THEN 'HIGH' ELSE 'MEDIUM' END,
    'IN_PROGRESS',
    (seq * 15.5),
    (seq * 8.2),
    (seq * 10),
    CURRENT_TIMESTAMP + (seq || ' days')::INTERVAL
FROM seeded_projects p
JOIN seeded_users u_assign ON u_assign.organization_id = p.organization_id AND u_assign.role = 'EMPLOYEE'
JOIN seeded_users u_report ON u_report.organization_id = p.organization_id AND u_report.role = 'MANAGER'
CROSS JOIN generate_series(1, 3) AS seq;

INSERT INTO financial_transactions (
    organization_id, project_id, user_id, amount, currency, exchange_rate, transaction_type, category, payment_method, transaction_date, cleared_date, status, reconciled, invoice_reference, description
)
SELECT
    o.organization_id,
    p.project_id,
    u.user_id,
    (CASE WHEN t.type = 'INCOME' THEN 1.0 ELSE -1.0 END) * t.base_amount * (1 + (seq * 0.05)),
    o.currency_code,
    CASE WHEN o.currency_code = 'EUR' THEN 1.085000 ELSE 1.000000 END,
    t.type,
    t.category,
    t.method,
    CURRENT_TIMESTAMP - (seq || ' days')::INTERVAL,
    CURRENT_TIMESTAMP - (seq || ' days')::INTERVAL + INTERVAL '12 hours',
    'COMPLETED',
    TRUE,
    'INV-' || UPPER(SUBSTRING(o.name FROM 1 FOR 3)) || '-' || (1000 + seq),
    'Automated transaction entry for ' || t.category || ' associated with ' || p.name
FROM organizations o
JOIN projects p ON p.organization_id = o.organization_id
JOIN users u ON u.organization_id = o.organization_id AND u.role = 'ADMINISTRATOR'
CROSS JOIN generate_series(1, 4) AS seq
CROSS JOIN LATERAL (
    VALUES
    ('EXPENSE', 'Software Licenses', 'CREDIT_CARD', 1250.00),
    ('EXPENSE', 'Hardware Infrastructure', 'WIRE_TRANSFER', 45000.00),
    ('INCOME', 'Milestone Payment', 'WIRE_TRANSFER', 150000.00),
    ('EXPENSE', 'Consulting Fees', 'ACH', 5000.00)
) AS t(type, category, method, base_amount)
WHERE seq % 2 = 0;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE financial_transactions TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;

GRANT SELECT ON TABLE organizations TO reporting_user;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE financial_transactions TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

GRANT ALL PRIVILEGES ON TABLE organizations TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE users TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE financial_transactions TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;