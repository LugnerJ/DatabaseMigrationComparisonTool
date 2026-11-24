DROP SCHEMA IF EXISTS app_core CASCADE;
CREATE SCHEMA app_core;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
INHERIT
NOCREATEDB
NOCREATEROLE
NOREPLICATION;

CREATE ROLE app_writer
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
INHERIT
NOCREATEDB
NOCREATEROLE
NOREPLICATION;

CREATE ROLE app_reader
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
INHERIT
NOCREATEDB
NOCREATEROLE
NOREPLICATION;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO app_reader, app_writer, app_admin;

CREATE TABLE app_core.tenants
(
    tenant_id               BIGINT PRIMARY KEY,
    tenant_code             VARCHAR(64) NOT NULL UNIQUE,
    legal_name              VARCHAR(255) NOT NULL,
    display_name            VARCHAR(255) NOT NULL,
    billing_email           VARCHAR(320) NOT NULL,
    support_email           VARCHAR(320),
    country_code            CHAR(2) NOT NULL,
    timezone_name           VARCHAR(64) NOT NULL,
    status                  VARCHAR(32) NOT NULL DEFAULT 'active',
    trial_ends_at           TIMESTAMP,
    metadata_json           JSON,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_core.accounts
(
    account_id              BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    account_uuid            UUID NOT NULL UNIQUE,
    email                   VARCHAR(320) NOT NULL,
    normalized_email        VARCHAR(320) NOT NULL,
    password_hash           TEXT NOT NULL,
    password_algo           VARCHAR(32) NOT NULL,
    password_updated_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    first_name              VARCHAR(128),
    last_name               VARCHAR(128),
    localer                  VARCHAR(16) NOT NULL DEFAULT 'en-US',
    account_status          VARCHAR(32) NOT NULL DEFAULT 'active',
    mfa_enabled             BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_count      INTEGER NOT NULL DEFAULT 0,
    last_login_at           TIMESTAMP,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, normalized_email)
);

CREATE TABLE app_core.teams
(
    team_id                 BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    team_code               VARCHAR(64) NOT NULL,
    team_name               VARCHAR(255) NOT NULL,
    description             TEXT,
    visibility              VARCHAR(16) NOT NULL DEFAULT 'private',
    is_archived             BOOLEAN NOT NULL DEFAULT FALSE,
    created_by_account_id   BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, team_code)
);

CREATE TABLE app_core.team_memberships
(
    team_membership_id      BIGINT PRIMARY KEY,
    team_id                 BIGINT NOT NULL REFERENCES app_core.teams(team_id) ON DELETE CASCADE,
    account_id              BIGINT NOT NULL REFERENCES app_core.accounts(account_id) ON DELETE CASCADE,
    member_role             VARCHAR(32) NOT NULL DEFAULT 'member',
    joined_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    invited_by_account_id   BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    invitation_note         TEXT,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (team_id, account_id)
);

CREATE TABLE app_core.projects
(
    project_id              BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    owning_team_id          BIGINT REFERENCES app_core.teams(team_id) ON DELETE RESTRICT,
    project_key             VARCHAR(64) NOT NULL,
    project_name            VARCHAR(255) NOT NULL,
    project_summary         TEXT,
    lifecycle_stage         VARCHAR(32) NOT NULL DEFAULT 'development',
    is_public               BOOLEAN NOT NULL DEFAULT FALSE,
    default_branch          VARCHAR(128) NOT NULL DEFAULT 'main',
    repo_url                TEXT,
    created_by_account_id   BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, project_key)
);

CREATE TABLE app_core.project_memberships
(
    project_membership_id   BIGINT PRIMARY KEY,
    project_id              BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    account_id              BIGINT NOT NULL REFERENCES app_core.accounts(account_id) ON DELETE CASCADE,
    access_level            VARCHAR(32) NOT NULL DEFAULT 'viewer',
    granted_by_account_id   BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    granted_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at              TIMESTAMP,
    UNIQUE (project_id, account_id)
);

CREATE TABLE app_core.environments
(
    environment_id          BIGINT PRIMARY KEY,
    project_id              BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    environment_name        VARCHAR(64) NOT NULL,
    environment_tier        VARCHAR(32) NOT NULL DEFAULT 'dev',
    region_code             VARCHAR(32) NOT NULL,
    endpoint_url            TEXT,
    secret_reference        TEXT,
    freeze_window_start     TIMESTAMP,
    freeze_window_end       TIMESTAMP,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, environment_name)
);

CREATE TABLE app_core.releases
(
    release_id              BIGINT PRIMARY KEY,
    project_id              BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    environment_id          BIGINT NOT NULL REFERENCES app_core.environments(environment_id) ON DELETE CASCADE,
    version_label           VARCHAR(128) NOT NULL,
    commit_sha              VARCHAR(64) NOT NULL,
    release_notes           TEXT,
    build_metadata_json     JSON,
    status                  VARCHAR(32) NOT NULL DEFAULT 'pending',
    requested_by_account_id BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    requested_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    started_at              TIMESTAMP,
    completed_at            TIMESTAMP,
    UNIQUE (project_id, environment_id, version_label)
);

CREATE TABLE app_core.release_artifacts
(
    artifact_id             BIGINT PRIMARY KEY,
    release_id              BIGINT NOT NULL REFERENCES app_core.releases(release_id) ON DELETE CASCADE,
    artifact_type           VARCHAR(64) NOT NULL,
    artifact_uri            TEXT NOT NULL,
    checksum_sha256         VARCHAR(128) NOT NULL,
    file_size_bytes         BIGINT NOT NULL,
    uploaded_by_account_id  BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    uploaded_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_core.api_keys
(
    api_key_id              BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    account_id              BIGINT NOT NULL REFERENCES app_core.accounts(account_id) ON DELETE CASCADE,
    key_identifier          VARCHAR(64) NOT NULL UNIQUE,
    key_hash                TEXT NOT NULL,
    key_scope               VARCHAR(64) NOT NULL,
    issued_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at              TIMESTAMP,
    revoked_at              TIMESTAMP,
    revoke_reason           TEXT
);

CREATE TABLE app_core.billing_accounts
(
    billing_account_id      BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL UNIQUE REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    provider_name           VARCHAR(64) NOT NULL,
    provider_customer_id    VARCHAR(128) NOT NULL,
    billing_currency        CHAR(3) NOT NULL,
    tax_identifier          VARCHAR(64),
    billing_cycle_anchor    DATE NOT NULL,
    autopay_enabled         BOOLEAN NOT NULL DEFAULT TRUE,
    delinquent              BOOLEAN NOT NULL DEFAULT FALSE,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_core.invoices
(
    invoice_id              BIGINT PRIMARY KEY,
    billing_account_id      BIGINT NOT NULL REFERENCES app_core.billing_accounts(billing_account_id) ON DELETE CASCADE,
    invoice_number          VARCHAR(64) NOT NULL UNIQUE,
    period_start_date       DATE NOT NULL,
    period_end_date         DATE NOT NULL,
    subtotal_amount         NUMERIC(14,2) NOT NULL,
    tax_amount              NUMERIC(14,2) NOT NULL,
    discount_amount         NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount            NUMERIC(14,2) NOT NULL,
    invoice_status          VARCHAR(32) NOT NULL DEFAULT 'open',
    issued_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at                  TIMESTAMP NOT NULL,
    paid_at                 TIMESTAMP
);

CREATE TABLE app_core.invoice_items
(
    invoice_item_id         BIGINT PRIMARY KEY,
    invoice_id              BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    line_number             INTEGER NOT NULL,
    sku_code                VARCHAR(64) NOT NULL,
    item_description        TEXT NOT NULL,
    quantity                NUMERIC(12,3) NOT NULL,
    unit_price              NUMERIC(14,4) NOT NULL,
    line_subtotal           NUMERIC(14,2) NOT NULL,
    line_tax                NUMERIC(14,2) NOT NULL,
    line_total              NUMERIC(14,2) NOT NULL,
    usage_from              TIMESTAMP,
    usage_to                TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE app_core.payments
(
    payment_id              BIGINT PRIMARY KEY,
    invoice_id              BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    payment_reference       VARCHAR(128) NOT NULL UNIQUE,
    payment_method          VARCHAR(64) NOT NULL,
    payment_amount          NUMERIC(14,2) NOT NULL,
    settlement_currency     CHAR(3) NOT NULL,
    provider_transaction_id VARCHAR(128),
    payment_status          VARCHAR(32) NOT NULL DEFAULT 'initiated',
    initiated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settled_at              TIMESTAMP,
    failed_at               TIMESTAMP,
    failure_reason          TEXT
);

CREATE TABLE app_core.notification_templates
(
    template_id             BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    template_key            VARCHAR(128) NOT NULL,
    channel                 VARCHAR(32) NOT NULL,
    localer                  VARCHAR(16) NOT NULL DEFAULT 'en-US',
    subject_template        TEXT,
    body_template           TEXT NOT NULL,
    is_enabled              BOOLEAN NOT NULL DEFAULT TRUE,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, template_key, channel, localer)
);
CREATE TABLE app_core.outbound_messages
(
    outbound_message_id     BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    template_id             BIGINT REFERENCES app_core.notification_templates(template_id) ON DELETE RESTRICT,
    recipient_address       VARCHAR(512) NOT NULL,
    channel                 VARCHAR(32) NOT NULL,
    rendered_subject        TEXT,
    rendered_body           TEXT NOT NULL,
    provider_name           VARCHAR(64),
    provider_message_id     VARCHAR(128),
    delivery_status         VARCHAR(32) NOT NULL DEFAULT 'queued',
    retry_count             INTEGER NOT NULL DEFAULT 0,
    next_retry_at           TIMESTAMP,
    sent_at                 TIMESTAMP,
    delivered_at            TIMESTAMP,
    failed_at               TIMESTAMP
);

CREATE TABLE app_core.job_queue
(
    job_id                  BIGINT PRIMARY KEY,
    tenant_id               BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    job_type                VARCHAR(128) NOT NULL,
    queue_name              VARCHAR(128) NOT NULL,
    priority_level          INTEGER NOT NULL DEFAULT 100,
    scheduled_for           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    started_at              TIMESTAMP,
    completed_at            TIMESTAMP,
    failed_at               TIMESTAMP,
    attempt_count           INTEGER NOT NULL DEFAULT 0,
    max_attempts            INTEGER NOT NULL DEFAULT 25,
    lock_token              VARCHAR(128),
    payload_json            JSON NOT NULL,
    result_json             JSON,
    error_message           TEXT
);

CREATE TABLE app_core.audit_logs
(
    audit_log_id            BIGINT PRIMARY KEY,
    tenant_id               BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    account_id              BIGINT REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    entity_type             VARCHAR(128) NOT NULL,
    entity_id               VARCHAR(128) NOT NULL,
    operation_name          VARCHAR(64) NOT NULL,
    operation_result        VARCHAR(32) NOT NULL,
    request_id              VARCHAR(128),
    source_ip_text          VARCHAR(64),
    user_agent_text         TEXT,
    before_state_json       JSON,
    after_state_json        JSON,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_accounts_tenant_status ON app_core.accounts (tenant_id, account_status);
CREATE INDEX idx_team_memberships_account_active ON app_core.team_memberships (account_id, is_active);
CREATE INDEX idx_projects_tenant_stage ON app_core.projects (tenant_id, lifecycle_stage);
CREATE INDEX idx_releases_project_env_status ON app_core.releases (project_id, environment_id, status);
CREATE INDEX idx_api_keys_tenant_account ON app_core.api_keys (tenant_id, account_id);
CREATE INDEX idx_invoices_billing_status_due ON app_core.invoices (billing_account_id, invoice_status, due_at);
CREATE INDEX idx_payments_invoice_status ON app_core.payments (invoice_id, payment_status);
CREATE INDEX idx_outbound_messages_tenant_status ON app_core.outbound_messages (tenant_id, delivery_status);
CREATE INDEX idx_job_queue_queue_schedule ON app_core.job_queue (queue_name, scheduled_for);
CREATE INDEX idx_audit_logs_tenant_created ON app_core.audit_logs (tenant_id, created_at);

REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM app_reader;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM app_writer;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA app_core TO app_admin;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_admin;