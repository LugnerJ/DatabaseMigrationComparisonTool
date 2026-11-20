DROP VIEW IF EXISTS project_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS account_users;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE organizations (
    organization_id bigint NOT NULL,
    organization_code varchar(40) NOT NULL,
    legal_name varchar(200) NOT NULL,
    display_name varchar(160) NOT NULL,
    industry varchar(120),
    country_code char(2) NOT NULL,
    billing_email varchar(320),
    is_active boolean NOT NULL DEFAULT true,
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_pkey PRIMARY KEY (organization_id),
    CONSTRAINT organizations_code_key UNIQUE (organization_code),
    CONSTRAINT organizations_country_code_length CHECK (length(country_code) = 2),
    CONSTRAINT organizations_name_length CHECK (length(trim(legal_name)) > 1)
);

CREATE SEQUENCE organizations_organization_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE organizations_organization_id_seq
    OWNED BY organizations.organization_id;

ALTER TABLE organizations
    ALTER COLUMN organization_id SET DEFAULT nextval('organizations_organization_id_seq'::regclass);

CREATE TABLE account_users (
    user_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    external_reference varchar(120),
    email varchar(320) NOT NULL,
    full_name varchar(180) NOT NULL,
    job_title varchar(140),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    locale_code varchar(20) NOT NULL DEFAULT 'en-US',
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamp with time zone,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_users_pkey PRIMARY KEY (user_id),
    CONSTRAINT account_users_organization_email_key UNIQUE (organization_id, email),
    CONSTRAINT account_users_organization_reference_key UNIQUE (organization_id, external_reference),
    CONSTRAINT account_users_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT account_users_email_format_check
        CHECK (position('@' IN email) > 1),
    CONSTRAINT account_users_name_check
        CHECK (length(trim(full_name)) > 1)
);

CREATE SEQUENCE account_users_user_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE account_users_user_id_seq
    OWNED BY account_users.user_id;

ALTER TABLE account_users
    ALTER COLUMN user_id SET DEFAULT nextval('account_users_user_id_seq'::regclass);

CREATE TABLE projects (
    project_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    project_key varchar(30) NOT NULL,
    project_name varchar(180) NOT NULL,
    description text,
    status varchar(30) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    budget numeric(14,2),
    start_date date,
    target_date date,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_by bigint NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_pkey PRIMARY KEY (project_id),
    CONSTRAINT projects_organization_key UNIQUE (organization_id, project_key),
    CONSTRAINT projects_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT projects_creator_fkey
        FOREIGN KEY (created_by)
        REFERENCES account_users (user_id),
    CONSTRAINT projects_status_check
        CHECK (status IN ('planned', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_check
        CHECK (budget IS NULL OR budget >= 0),
    CONSTRAINT projects_dates_check
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);

CREATE SEQUENCE projects_project_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 10000
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE projects_project_id_seq
    OWNED BY projects.project_id;

ALTER TABLE projects
    ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq'::regclass);

CREATE TABLE project_members (
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    member_role varchar(40) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamp with time zone,
    permissions jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT project_members_pkey PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fkey
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT project_members_user_fkey
        FOREIGN KEY (user_id)
        REFERENCES account_users (user_id),
    CONSTRAINT project_members_role_check
        CHECK (member_role IN ('owner', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_members_allocation_check
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_check
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    task_id bigint NOT NULL,
    project_id bigint NOT NULL,
    assignee_id bigint,
    parent_task_id bigint,
    task_code varchar(40) NOT NULL,
    title varchar(240) NOT NULL,
    details text,
    status varchar(30) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(8,2),
    actual_hours numeric(8,2),
    due_date date,
    completed_at timestamp with time zone,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_pkey PRIMARY KEY (task_id),
    CONSTRAINT tasks_project_code_key UNIQUE (project_id, task_code),
    CONSTRAINT tasks_project_fkey
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT tasks_assignee_fkey
        FOREIGN KEY (assignee_id)
        REFERENCES account_users (user_id),
    CONSTRAINT tasks_parent_fkey
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT tasks_status_check
        CHECK (status IN ('open', 'in_progress', 'blocked', 'completed', 'cancelled')),
    CONSTRAINT tasks_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_check
        CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT tasks_actual_hours_check
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_title_check
        CHECK (length(trim(title)) > 0)
);

CREATE SEQUENCE tasks_task_id_seq
    AS bigint
    START WITH 50000
    INCREMENT BY 1
    MINVALUE 50000
    NO MAXVALUE
    CACHE 100;

ALTER SEQUENCE tasks_task_id_seq
    OWNED BY tasks.task_id;

ALTER TABLE tasks
    ALTER COLUMN task_id SET DEFAULT nextval('tasks_task_id_seq'::regclass);

CREATE TABLE task_comments (
    comment_id bigint NOT NULL,
    task_id bigint NOT NULL,
    author_id bigint NOT NULL,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_pkey PRIMARY KEY (comment_id),
    CONSTRAINT task_comments_task_fkey
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fkey
        FOREIGN KEY (author_id)
        REFERENCES account_users (user_id),
    CONSTRAINT task_comments_body_check
        CHECK (length(trim(comment_body)) > 0)
);

CREATE SEQUENCE task_comments_comment_id_seq
    AS bigint
    START WITH 100000
    INCREMENT BY 1
    MINVALUE 100000
    NO MAXVALUE
    CACHE 100;

ALTER SEQUENCE task_comments_comment_id_seq
    OWNED BY task_comments.comment_id;

ALTER TABLE task_comments
    ALTER COLUMN comment_id SET DEFAULT nextval('task_comments_comment_id_seq'::regclass);

CREATE TABLE invoices (
    invoice_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    currency_code char(3) NOT NULL,
    issue_date date NOT NULL,
    due_date date NOT NULL,
    status varchar(30) NOT NULL DEFAULT 'draft',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    issued_by bigint,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoices_organization_number_key UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT invoices_issuer_fkey
        FOREIGN KEY (issued_by)
        REFERENCES account_users (user_id),
    CONSTRAINT invoices_status_check
        CHECK (status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_check
        CHECK (length(currency_code) = 3),
    CONSTRAINT invoices_dates_check
        CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_check
        CHECK (subtotal >= 0 AND tax_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_total_check
        CHECK (total_amount = subtotal + tax_amount)
);

CREATE SEQUENCE invoices_invoice_id_seq
    AS bigint
    START WITH 200000
    INCREMENT BY 1
    MINVALUE 200000
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE invoices_invoice_id_seq
    OWNED BY invoices.invoice_id;

ALTER TABLE invoices
    ALTER COLUMN invoice_id SET DEFAULT nextval('invoices_invoice_id_seq'::regclass);

CREATE TABLE invoice_lines (
    invoice_line_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    project_id bigint,
    description varchar(300) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1,
    unit_price numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL DEFAULT 0,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    line_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT invoice_lines_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_lines_invoice_fkey
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_lines_project_fkey
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT invoice_lines_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_tax_check
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_total_check
        CHECK (line_total = round(quantity * unit_price, 2)),
    CONSTRAINT invoice_lines_description_check
        CHECK (length(trim(description)) > 0)
);

CREATE SEQUENCE invoice_lines_invoice_line_id_seq
    AS bigint
    START WITH 300000
    INCREMENT BY 1
    MINVALUE 300000
    NO MAXVALUE
    CACHE 100;

ALTER SEQUENCE invoice_lines_invoice_line_id_seq
    OWNED BY invoice_lines.invoice_line_id;

ALTER TABLE invoice_lines
    ALTER COLUMN invoice_line_id SET DEFAULT nextval('invoice_lines_invoice_line_id_seq'::regclass);

CREATE TABLE audit_events (
    event_id bigint NOT NULL,
    organization_id bigint,
    actor_user_id bigint,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    request_id uuid,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (event_id),
    CONSTRAINT audit_events_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_actor_fkey
        FOREIGN KEY (actor_user_id)
        REFERENCES account_users (user_id),
    CONSTRAINT audit_events_type_check
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_check
        CHECK (length(trim(entity_type)) > 0)
);

CREATE SEQUENCE audit_events_event_id_seq
    AS bigint
    START WITH 500000
    INCREMENT BY 1
    MINVALUE 500000
    NO MAXVALUE
    CACHE 200;

ALTER SEQUENCE audit_events_event_id_seq
    OWNED BY audit_events.event_id;

ALTER TABLE audit_events
    ALTER COLUMN event_id SET DEFAULT nextval('audit_events_event_id_seq'::regclass);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, country_code);

CREATE INDEX account_users_organization_active_idx
    ON account_users (organization_id, is_active);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, status, priority);

CREATE INDEX project_members_user_idx
    ON project_members (user_id, joined_at);

CREATE INDEX tasks_project_status_due_date_idx
    ON tasks (project_id, status, due_date);

CREATE INDEX tasks_assignee_status_idx
    ON tasks (assignee_id, status);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX invoices_organization_status_due_idx
    ON invoices (organization_id, status, due_date);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at);

CREATE INDEX audit_events_payload_gin_idx
    ON audit_events USING gin (event_payload);

CREATE VIEW project_summary AS
SELECT
    p.project_id,
    p.organization_id,
    o.organization_code,
    o.display_name AS organization_name,
    p.project_key,
    p.project_name,
    p.status,
    p.priority,
    p.budget,
    p.start_date,
    p.target_date,
    count(DISTINCT pm.user_id) AS member_count,
    count(DISTINCT t.task_id) AS task_count,
    count(DISTINCT t.task_id) FILTER (WHERE t.status = 'completed') AS completed_task_count,
    coalesce(sum(t.estimated_hours), 0)::numeric(12,2) AS estimated_hours,
    coalesce(sum(t.actual_hours), 0)::numeric(12,2) AS actual_hours,
    p.created_at,
    p.updated_at
FROM projects AS p
JOIN organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN project_members AS pm
    ON pm.project_id = p.project_id
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
GROUP BY
    p.project_id,
    p.organization_id,
    o.organization_code,
    o.display_name,
    p.project_key,
    p.project_name,
    p.status,
    p.priority,
    p.budget,
    p.start_date,
    p.target_date,
    p.created_at,
    p.updated_at;

REVOKE ALL PRIVILEGES ON TABLE organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE account_users FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_members FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoice_lines FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE account_users TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_owner;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_lines TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;
GRANT SELECT ON TABLE project_summary TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE account_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_lines TO app_writer;
GRANT INSERT ON TABLE audit_events TO app_writer;
GRANT SELECT ON TABLE audit_events TO app_writer;
GRANT SELECT ON TABLE project_summary TO app_writer;

GRANT SELECT ON TABLE organizations TO app_reader;
GRANT SELECT ON TABLE account_users TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE project_members TO app_reader;
GRANT SELECT ON TABLE tasks TO app_reader;
GRANT SELECT ON TABLE task_comments TO app_reader;
GRANT SELECT ON TABLE invoices TO app_reader;
GRANT SELECT ON TABLE invoice_lines TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;
GRANT SELECT ON TABLE project_summary TO app_reader;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE account_users_user_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_lines_invoice_line_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE account_users_user_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE invoice_lines_invoice_line_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_events_event_id_seq TO app_owner;