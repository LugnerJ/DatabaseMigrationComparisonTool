ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_dept_head;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS attachments;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS time_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_accounts;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id bigserial PRIMARY KEY,
    org_name varchar(255) NOT NULL,
    legal_name varchar(500) NOT NULL,
    tax_id varchar(100) UNIQUE NOT NULL,
    website_url varchar(2048),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_org_name_length CHECK (char_length(org_name) >= 3),
    CONSTRAINT chk_website_protocol CHECK (website_url IS NULL OR website_url LIKE 'http://%' OR website_url LIKE 'https://%')
);

CREATE TABLE departments (
    dept_id bigserial PRIMARY KEY,
    org_id bigint NOT NULL REFERENCES organizations(org_id) ON DELETE CASCADE,
    dept_name varchar(255) NOT NULL,
    dept_code varchar(50) NOT NULL,
    budget numeric(15, 2) DEFAULT 0.00 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_dept_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_dept_code_upper CHECK (dept_code = upper(dept_code)),
    CONSTRAINT uq_org_dept_code UNIQUE (org_id, dept_code)
);

CREATE TABLE users_accounts (
    user_id bigserial PRIMARY KEY,
    dept_id bigint REFERENCES departments(dept_id) ON DELETE CASCADE,
    email varchar(255) UNIQUE NOT NULL,
    password_hash varchar(255) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    role_type varchar(50) DEFAULT 'employee' NOT NULL,
    hourly_rate numeric(10, 2) DEFAULT 0.00 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_hourly_rate CHECK (hourly_rate >= 0.00),
    CONSTRAINT chk_role_values CHECK (role_type IN ('admin', 'manager', 'employee', 'contractor')),
    CONSTRAINT chk_valid_names CHECK (
        char_length(first_name) >= 2 AND
        char_length(last_name) >= 2 AND
        first_name ~* '^[A-Za-z\-'' ]+$' AND
        last_name ~* '^[A-Za-z\-'' ]+$'
    )
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    dept_id bigint NOT NULL REFERENCES departments(dept_id) ON DELETE CASCADE,
    project_name varchar(255) NOT NULL,
    description text,
    start_date date NOT NULL,
    estimated_end_date date,
    actual_end_date date,
    project_status varchar(50) DEFAULT 'planning' NOT NULL,
    estimated_budget numeric(15, 2) DEFAULT 0.00 NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_project_dates CHECK (estimated_end_date IS NULL OR estimated_end_date >= start_date),
    CONSTRAINT chk_project_actual_end CHECK (actual_end_date IS NULL OR actual_end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (estimated_budget >= 0.00),
    CONSTRAINT chk_project_status CHECK (project_status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
    CONSTRAINT chk_project_financials CHECK (
        estimated_budget >= 0.00 AND
        (estimated_budget > 10000.00 OR project_status <> 'active')
    )
);

CREATE TABLE tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    creator_id bigint NOT NULL REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    task_title varchar(255) NOT NULL,
    task_description text,
    priority varchar(20) DEFAULT 'medium' NOT NULL,
    task_status varchar(50) DEFAULT 'todo' NOT NULL,
    estimated_hours numeric(6, 2) DEFAULT 0.00 NOT NULL,
    due_date date,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_task_hours CHECK (estimated_hours >= 0.00),
    CONSTRAINT chk_task_priority CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT chk_task_status CHECK (task_status IN ('todo', 'in_progress', 'review', 'done', 'blocked')),
    CONSTRAINT chk_task_complexity CHECK (
        (priority = 'critical' AND estimated_hours >= 1.00) OR
        (priority <> 'critical')
    )
);

CREATE TABLE task_assignments (
    assignment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    assigned_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    assigned_by bigint REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    CONSTRAINT uq_task_user UNIQUE (task_id, user_id)
);

CREATE TABLE time_logs (
    log_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    hours_logged numeric(5, 2) NOT NULL,
    work_date date NOT NULL,
    description text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_hours_logged CHECK (hours_logged > 0.00 AND hours_logged <= 24.00)
);

CREATE TABLE comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    comment_text text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE attachments (
    attachment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    uploaded_by bigint NOT NULL REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    file_name varchar(255) NOT NULL,
    file_size_kb integer NOT NULL,
    file_path varchar(1024) NOT NULL,
    uploaded_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_file_size CHECK (file_size_kb > 0)
);

CREATE TABLE audit_logs (
    audit_id bigserial PRIMARY KEY,
    user_id bigint REFERENCES users_accounts(user_id) ON DELETE CASCADE,
    action_type varchar(100) NOT NULL,
    table_name varchar(100) NOT NULL,
    record_id bigint,
    old_value_preview text,
    new_value_preview text,
    client_query_hash varchar(64),
    performed_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_action_type_upper CHECK (action_type = upper(action_type))
);

ALTER TABLE organizations ADD COLUMN billing_email varchar(255);
ALTER TABLE departments ADD COLUMN department_head_id bigint;
ALTER TABLE departments ADD CONSTRAINT fk_dept_head FOREIGN KEY (department_head_id) REFERENCES users_accounts(user_id) ON DELETE RESTRICT;

INSERT INTO organizations (org_name, legal_name, tax_id, website_url, is_active, billing_email)
VALUES (
    'Aether Industries',
    'Aether Industries Global Ltd.',
    'US-8837192-X',
    'https://aetherindustries.example.com',
    true,
    'billing@aetherindustries.example.com'
);

INSERT INTO organizations (org_name, legal_name, tax_id, website_url, is_active, billing_email)
VALUES (
    'Vortex Technology',
    'Vortex Software and Services LLC',
    'DE-4412290-B',
    'https://vortextech.example.com',
    true,
    'finance@vortextech.example.com'
);

INSERT INTO departments (org_id, dept_name, dept_code, budget, is_active)
VALUES (
    1,
    'Engineering Division',
    'ENG',
    2500000.00,
    true
);

INSERT INTO departments (org_id, dept_name, dept_code, budget, is_active)
VALUES (
    1,
    'Product Management',
    'PROD',
    750000.00,
    true
);

INSERT INTO departments (org_id, dept_name, dept_code, budget, is_active)
VALUES (
    2,
    'Research and Development',
    'RAD',
    1800000.00,
    true
);

INSERT INTO users_accounts (dept_id, email, password_hash, first_name, last_name, role_type, hourly_rate, is_active)
VALUES (
    1,
    'sarah.connor@aetherindustries.example.com',
    '$2b$12$K3Y4X5z6A7b8C9d0e1f2g3h4i5j6k7l8m9n0o1p2q3r4s5t6u7v8w',
    'Sarah',
    'Connor',
    'admin',
    125.00,
    true
);

INSERT INTO users_accounts (dept_id, email, password_hash, first_name, last_name, role_type, hourly_rate, is_active)
VALUES (
    1,
    'john.doe@aetherindustries.example.com',
    '$2b$12$R4y5X6z7A8b9C0d1e2f3g4h5i6j7k8l9m0n1o2p3q4r5s6t7u8v9w',
    'John',
    'Doe',
    'manager',
    95.00,
    true
);

INSERT INTO users_accounts (dept_id, email, password_hash, first_name, last_name, role_type, hourly_rate, is_active)
VALUES (
    2,
    'alice.smith@aetherindustries.example.com',
    '$2b$12$S5z6A7b8C9d0e1f2g3h4i5j6k7l8m9n0o1p2q3r4s5t6u7v8w9x0y',
    'Alice',
    'Smith',
    'employee',
    75.00,
    true
);

UPDATE departments SET department_head_id = 1 WHERE dept_id = 1;
UPDATE departments SET department_head_id = 2 WHERE dept_id = 2;

INSERT INTO projects (dept_id, project_name, description, start_date, estimated_end_date, project_status, estimated_budget)
VALUES (
    1,
    'Project Phoenix',
    'Revamping the enterprise core architectural platform to support high-throughput cloud streaming systems.',
    CURRENT_DATE,
    CURRENT_DATE + INTERVAL '180 days',
    'active',
    750000.00
);

INSERT INTO projects (dept_id, project_name, description, start_date, estimated_end_date, project_status, estimated_budget)
VALUES (
    1,
    'Project Apollo',
    'Integration layer migration from SOAP protocols to secure gRPC service pipelines.',
    CURRENT_DATE - INTERVAL '30 days',
    CURRENT_DATE + INTERVAL '60 days',
    'active',
    320000.00
);

INSERT INTO tasks (project_id, creator_id, task_title, task_description, priority, task_status, estimated_hours, due_date)
VALUES (
    1,
    1,
    'Setup Kubernetes Cluster Pipeline',
    'Provision multi-region production grade Kubernetes clusters utilizing automated terraform templates.',
    'critical',
    'in_progress',
    120.00,
    CURRENT_DATE + INTERVAL '15 days'
);

INSERT INTO tasks (project_id, creator_id, task_title, task_description, priority, task_status, estimated_hours, due_date)
VALUES (
    1,
    2,
    'Database Schema Refactoring',
    'Refactor high-volume timeseries metrics table and migrate historical partitions to secondary storage spaces.',
    'high',
    'todo',
    80.00,
    CURRENT_DATE + INTERVAL '45 days'
);

INSERT INTO task_assignments (task_id, user_id, assigned_by)
VALUES (
    1,
    2,
    1
);

INSERT INTO task_assignments (task_id, user_id, assigned_by)
VALUES (
    1,
    3,
    1
);

INSERT INTO time_logs (task_id, user_id, hours_logged, work_date, description)
VALUES (
    1,
    2,
    6.50,
    CURRENT_DATE - INTERVAL '1 day',
    'Configured basic deployment state charts and tested integration webhooks.'
);

INSERT INTO comments (task_id, user_id, comment_text)
VALUES (
    1,
    3,
    'Initial deployment config is complete. Proceeding with network policy security lockdown trials.'
);

GRANT SELECT ON TABLE organizations TO migration_readonly_user;
GRANT SELECT ON TABLE departments TO migration_readonly_user;
GRANT SELECT ON TABLE users_accounts TO migration_readonly_user;
GRANT SELECT ON TABLE projects TO migration_readonly_user;
GRANT SELECT ON TABLE tasks TO migration_readonly_user;
GRANT SELECT ON TABLE task_assignments TO migration_readonly_user;
GRANT SELECT ON TABLE time_logs TO migration_readonly_user;
GRANT SELECT ON TABLE comments TO migration_readonly_user;
GRANT SELECT ON TABLE attachments TO migration_readonly_user;
GRANT SELECT ON TABLE audit_logs TO migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_accounts TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE time_logs TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE attachments TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;