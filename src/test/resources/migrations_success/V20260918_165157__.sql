DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS reporting_role;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_role NOLOGIN;

CREATE TABLE organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(32) NOT NULL,
    legal_name varchar(200) NOT NULL,
    display_name varchar(200) NOT NULL,
    billing_email varchar(320),
    country_code char(2) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_legal_name_unique UNIQUE (legal_name),
    CONSTRAINT organizations_country_code_valid CHECK (
        country_code ~ '^[A-Z]{2}$'
        AND country_code = upper(country_code)
    ),
    CONSTRAINT organizations_email_valid CHECK (
        billing_email IS NULL
        OR billing_email ~* '^[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}$'
    )
);

CREATE TABLE app_users (
    user_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_identifier varchar(128) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    is_service_account boolean NOT NULL DEFAULT false,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT app_users_external_identifier_unique
        UNIQUE (organization_id, external_identifier),
    CONSTRAINT app_users_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT app_users_status_valid CHECK (
        account_status IN ('active', 'inactive', 'locked', 'pending')
    ),
    CONSTRAINT app_users_name_valid CHECK (
        length(trim(first_name)) >= 1
        AND length(trim(last_name)) >= 1
    ),
    CONSTRAINT app_users_email_valid CHECK (
        email ~* '^[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}$'
    )
);

CREATE TABLE projects (
    project_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_code varchar(40) NOT NULL,
    project_name varchar(200) NOT NULL,
    description text,
    lifecycle_status varchar(24) NOT NULL DEFAULT 'planning',
    priority smallint NOT NULL DEFAULT 3,
    starts_on date,
    ends_on date,
    budget_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT projects_created_by_fk
        FOREIGN KEY (created_by) REFERENCES app_users (user_id),
    CONSTRAINT projects_code_unique
        UNIQUE (organization_id, project_code),
    CONSTRAINT projects_status_valid CHECK (
        lifecycle_status IN ('planning', 'active', 'paused', 'completed', 'cancelled')
    ),
    CONSTRAINT projects_priority_valid CHECK (
        priority BETWEEN 1 AND 5
    ),
    CONSTRAINT projects_dates_valid CHECK (
        ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on
    ),
    CONSTRAINT projects_budget_valid CHECK (
        budget_amount >= 0.00
    )
);

CREATE TABLE project_members (
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    membership_role varchar(32) NOT NULL,
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT project_members_role_valid CHECK (
        membership_role IN ('owner', 'manager', 'developer', 'analyst', 'viewer')
    ),
    CONSTRAINT project_members_allocation_valid CHECK (
        allocation_percent > 0.00
        AND allocation_percent <= 100.00
    ),
    CONSTRAINT project_members_dates_valid CHECK (
        left_at IS NULL OR left_at >= joined_at
    )
);

CREATE TABLE tasks (
    task_id bigint PRIMARY KEY,
    project_id bigint NOT NULL,
    assigned_user_id bigint,
    parent_task_id bigint,
    task_key varchar(64) NOT NULL,
    title varchar(240) NOT NULL,
    details text,
    task_status varchar(24) NOT NULL DEFAULT 'open',
    task_type varchar(24) NOT NULL DEFAULT 'task',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_at timestamptz,
    completed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT tasks_assigned_user_fk
        FOREIGN KEY (assigned_user_id) REFERENCES app_users (user_id),
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id) REFERENCES tasks (task_id),
    CONSTRAINT tasks_key_unique
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_valid CHECK (
        task_status IN ('open', 'in_progress', 'blocked', 'resolved', 'closed')
    ),
    CONSTRAINT tasks_type_valid CHECK (
        task_type IN ('task', 'bug', 'feature', 'risk', 'milestone')
    ),
    CONSTRAINT tasks_priority_valid CHECK (
        priority BETWEEN 1 AND 5
    ),
    CONSTRAINT tasks_hours_valid CHECK (
        (estimated_hours IS NULL OR estimated_hours >= 0.00)
        AND (actual_hours IS NULL OR actual_hours >= 0.00)
    ),
    CONSTRAINT tasks_completion_valid CHECK (
        task_status IN ('resolved', 'closed')
        OR completed_at IS NULL
    )
);

CREATE TABLE task_comments (
    comment_id bigint PRIMARY KEY,
    task_id bigint NOT NULL,
    author_user_id bigint NOT NULL,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at timestamptz,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id) REFERENCES app_users (user_id),
    CONSTRAINT task_comments_body_valid CHECK (
        length(trim(comment_body)) >= 1
        AND length(comment_body) <= 10000
    ),
    CONSTRAINT task_comments_edit_valid CHECK (
        edited_at IS NULL OR edited_at >= created_at
    )
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_id bigint,
    invoice_number varchar(64) NOT NULL,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
    ),
    CONSTRAINT invoices_dates_valid CHECK (
        due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on
    ),
    CONSTRAINT invoices_amounts_valid CHECK (
        subtotal >= 0.00
        AND tax_amount >= 0.00
        AND total_amount >= 0.00
        AND total_amount = subtotal + tax_amount
    ),
    CONSTRAINT invoices_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
        AND currency_code = upper(currency_code)
    )
);

CREATE TABLE invoice_items (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    task_id bigint,
    item_description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1.000,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_items_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT invoice_items_description_valid CHECK (
        length(trim(item_description)) >= 1
    ),
    CONSTRAINT invoice_items_amounts_valid CHECK (
        quantity > 0.000
        AND unit_price >= 0.00
        AND line_total = round(quantity * unit_price, 2)
    )
);

CREATE TABLE audit_events (
    event_id bigint PRIMARY KEY,
    organization_id bigint,
    actor_user_id bigint,
    event_type varchar(64) NOT NULL,
    entity_type varchar(64) NOT NULL,
    entity_id bigint,
    event_payload json,
    request_identifier varchar(128),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id) REFERENCES app_users (user_id),
    CONSTRAINT audit_events_type_valid CHECK (
        length(trim(event_type)) >= 1
        AND length(trim(entity_type)) >= 1
    ),
    CONSTRAINT audit_events_entity_id_valid CHECK (
        entity_id IS NULL OR entity_id > 0
    )
);

CREATE INDEX projects_status_priority_idx
    ON projects (organization_id, lifecycle_status, priority);

CREATE INDEX project_members_user_idx
    ON project_members (user_id, project_id);

CREATE INDEX tasks_assignment_status_idx
    ON tasks (assigned_user_id, task_status, due_at);

CREATE INDEX tasks_project_parent_idx
    ON tasks (project_id, parent_task_id);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX invoices_status_due_idx
    ON invoices (organization_id, invoice_status, due_on);

CREATE INDEX invoice_items_invoice_idx
    ON invoice_items (invoice_id, task_id);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

REVOKE ALL ON organizations FROM PUBLIC;
REVOKE ALL ON app_users FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_members FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON task_comments FROM PUBLIC;
REVOKE ALL ON invoices FROM PUBLIC;
REVOKE ALL ON invoice_items FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO reporting_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO app_owner;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON app_users TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_members TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_comments TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON invoice_items TO app_reader;
GRANT SELECT ON audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT SELECT ON organizations TO reporting_role;
GRANT SELECT ON app_users TO reporting_role;
GRANT SELECT ON projects TO reporting_role;
GRANT SELECT ON project_members TO reporting_role;
GRANT SELECT ON tasks TO reporting_role;
GRANT SELECT ON task_comments TO reporting_role;
GRANT SELECT ON invoices TO reporting_role;
GRANT SELECT ON invoice_items TO reporting_role;
GRANT SELECT ON audit_events TO reporting_role;

GRANT app_reader TO app_writer;
GRANT reporting_role TO app_reader;