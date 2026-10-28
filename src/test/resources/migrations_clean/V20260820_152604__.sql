DROP VIEW IF EXISTS public.crm_account_summary;
DROP VIEW IF EXISTS public.crm_pipeline_summary;
DROP TABLE IF EXISTS public.crm_contact_notes;
DROP TABLE IF EXISTS public.crm_account_tags;
DROP TABLE IF EXISTS public.crm_activities;
DROP TABLE IF EXISTS public.crm_opportunities;
DROP TABLE IF EXISTS public.crm_contacts;
DROP TABLE IF EXISTS public.crm_tags;
DROP TABLE IF EXISTS public.crm_accounts;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
COMMIT;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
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

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_reporting;
GRANT app_writer TO app_admin;
GRANT app_reporting TO app_admin;
COMMIT;

CREATE TABLE public.crm_accounts (
    account_id BIGSERIAL PRIMARY KEY,
    account_code VARCHAR(32) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    industry VARCHAR(100),
    annual_revenue NUMERIC(18, 2),
    employee_count INTEGER,
    lifecycle_stage VARCHAR(32) NOT NULL DEFAULT 'prospect',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_accounts_revenue_positive
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0),
    CONSTRAINT crm_accounts_employee_count_positive
        CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT crm_accounts_stage_valid
        CHECK (
            lifecycle_stage IN (
                'prospect',
                'qualified',
                'customer',
                'inactive',
                'archived'
            )
        )
);

CREATE TABLE public.crm_contacts (
    contact_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone VARCHAR(40),
    job_title VARCHAR(150),
    is_primary_contact BOOLEAN NOT NULL DEFAULT FALSE,
    consented_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_contacts_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.crm_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.crm_opportunities (
    opportunity_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    opportunity_name VARCHAR(200) NOT NULL,
    sales_stage VARCHAR(40) NOT NULL DEFAULT 'discovery',
    probability NUMERIC(5, 2) NOT NULL DEFAULT 0,
    estimated_value NUMERIC(18, 2) NOT NULL DEFAULT 0,
    expected_close_date DATE,
    owner_name VARCHAR(150) NOT NULL,
    source_channel VARCHAR(80),
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_opportunities_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.crm_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT crm_opportunities_probability_valid
        CHECK (probability >= 0 AND probability <= 100),
    CONSTRAINT crm_opportunities_value_valid
        CHECK (estimated_value >= 0),
    CONSTRAINT crm_opportunities_stage_valid
        CHECK (
            sales_stage IN (
                'discovery',
                'qualification',
                'proposal',
                'negotiation',
                'won',
                'lost'
            )
        )
);

CREATE TABLE public.crm_activities (
    activity_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    contact_id BIGINT,
    opportunity_id BIGINT,
    activity_type VARCHAR(40) NOT NULL,
    subject VARCHAR(240) NOT NULL,
    activity_details TEXT,
    activity_status VARCHAR(30) NOT NULL DEFAULT 'open',
    scheduled_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_by VARCHAR(150) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_activities_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.crm_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT crm_activities_contact_fk
        FOREIGN KEY (contact_id)
        REFERENCES public.crm_contacts (contact_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT crm_activities_opportunity_fk
        FOREIGN KEY (opportunity_id)
        REFERENCES public.crm_opportunities (opportunity_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT crm_activities_type_valid
        CHECK (
            activity_type IN (
                'call',
                'email',
                'meeting',
                'task',
                'note',
                'visit'
            )
        ),
    CONSTRAINT crm_activities_status_valid
        CHECK (
            activity_status IN (
                'open',
                'in_progress',
                'completed',
                'cancelled'
            )
        )
);

CREATE TABLE public.crm_tags (
    tag_id BIGSERIAL PRIMARY KEY,
    tag_name VARCHAR(80) NOT NULL UNIQUE,
    tag_color VARCHAR(20),
    description VARCHAR(300),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.crm_account_tags (
    account_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    assigned_by VARCHAR(150) NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (account_id, tag_id),
    CONSTRAINT crm_account_tags_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.crm_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT crm_account_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES public.crm_tags (tag_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.crm_contact_notes (
    note_id BIGSERIAL PRIMARY KEY,
    contact_id BIGINT NOT NULL,
    note_title VARCHAR(200) NOT NULL,
    note_body TEXT NOT NULL,
    visibility VARCHAR(30) NOT NULL DEFAULT 'internal',
    created_by VARCHAR(150) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_contact_notes_contact_fk
        FOREIGN KEY (contact_id)
        REFERENCES public.crm_contacts (contact_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT crm_contact_notes_visibility_valid
        CHECK (
            visibility IN (
                'internal',
                'management',
                'restricted'
            )
        )
);
COMMIT;

CREATE INDEX crm_accounts_stage_active_idx
    ON public.crm_accounts (lifecycle_stage, is_active);

CREATE INDEX crm_accounts_industry_idx
    ON public.crm_accounts (industry);

CREATE INDEX crm_contacts_account_name_idx
    ON public.crm_contacts (account_id, last_name, first_name);

CREATE INDEX crm_contacts_primary_idx
    ON public.crm_contacts (account_id, is_primary_contact);

CREATE INDEX crm_opportunities_account_stage_idx
    ON public.crm_opportunities (account_id, sales_stage);

CREATE INDEX crm_opportunities_close_date_idx
    ON public.crm_opportunities (expected_close_date);

CREATE INDEX crm_activities_account_schedule_idx
    ON public.crm_activities (account_id, scheduled_at);

CREATE INDEX crm_activities_open_idx
    ON public.crm_activities (activity_status, scheduled_at);

CREATE INDEX crm_contact_notes_contact_created_idx
    ON public.crm_contact_notes (contact_id, created_at DESC);

CREATE INDEX crm_account_tags_tag_account_idx
    ON public.crm_account_tags (tag_id, account_id);
COMMIT;

CREATE VIEW public.crm_account_summary AS
SELECT
    a.account_id,
    a.account_code,
    a.display_name,
    a.industry,
    a.lifecycle_stage,
    a.is_active,
    COUNT(DISTINCT c.contact_id) AS contact_count,
    COUNT(DISTINCT o.opportunity_id) AS opportunity_count,
    COALESCE(
        SUM(
            CASE
                WHEN o.sales_stage NOT IN ('won', 'lost')
                THEN o.estimated_value * (o.probability / 100.0)
                ELSE 0
            END
        ),
        0
    ) AS weighted_pipeline_value,
    MAX(
        CASE
            WHEN o.sales_stage NOT IN ('won', 'lost')
            THEN o.expected_close_date
            ELSE NULL
        END
    ) AS next_expected_close_date
FROM public.crm_accounts AS a
LEFT JOIN public.crm_contacts AS c
    ON c.account_id = a.account_id
LEFT JOIN public.crm_opportunities AS o
    ON o.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.display_name,
    a.industry,
    a.lifecycle_stage,
    a.is_active;

CREATE VIEW public.crm_pipeline_summary AS
SELECT
    o.sales_stage,
    COUNT(*) AS opportunity_count,
    SUM(o.estimated_value) AS gross_pipeline_value,
    SUM(
        o.estimated_value * (o.probability / 100.0)
    ) AS weighted_pipeline_value,
    MIN(o.expected_close_date) AS earliest_expected_close_date,
    MAX(o.expected_close_date) AS latest_expected_close_date
FROM public.crm_opportunities AS o
GROUP BY o.sales_stage;
COMMIT;

REVOKE ALL ON TABLE public.crm_accounts FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_contacts FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_opportunities FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_activities FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_tags FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_account_tags FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_contact_notes FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_account_summary FROM PUBLIC;
REVOKE ALL ON TABLE public.crm_pipeline_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON TABLE public.crm_accounts TO app_reader;
GRANT SELECT ON TABLE public.crm_contacts TO app_reader;
GRANT SELECT ON TABLE public.crm_opportunities TO app_reader;
GRANT SELECT ON TABLE public.crm_activities TO app_reader;
GRANT SELECT ON TABLE public.crm_tags TO app_reader;
GRANT SELECT ON TABLE public.crm_account_tags TO app_reader;
GRANT SELECT ON TABLE public.crm_contact_notes TO app_reader;
GRANT SELECT ON TABLE public.crm_account_summary TO app_reader;
GRANT SELECT ON TABLE public.crm_pipeline_summary TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_contacts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_opportunities TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_activities TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_account_tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.crm_contact_notes TO app_writer;

GRANT SELECT ON TABLE public.crm_account_summary TO app_reporting;
GRANT SELECT ON TABLE public.crm_pipeline_summary TO app_reporting;
GRANT SELECT ON TABLE public.crm_accounts TO app_reporting;
GRANT SELECT ON TABLE public.crm_opportunities TO app_reporting;

GRANT ALL PRIVILEGES ON TABLE public.crm_accounts TO app_admin;
GRANT ALL PRIVILEGES ON TABLE public.crm_contacts TO app_admin;
GRANT ALL PRIVILEGES ON TABLE public.crm_opportunities TO app_admin;
GRANT ALL PRIVILEGES ON TABLE public.crm_activities TO app_admin;
GRANT ALL PRIVILEGES ON TABLE public.crm_tags TO app_admin;
GRANT ALL PRIVILEGES ON TABLE public.crm_account_tags TO app_admin;
GRANT ALL PRIVILEGES ON TABLE public.crm_contact_notes TO app_admin;
GRANT SELECT ON TABLE public.crm_account_summary TO app_admin;
GRANT SELECT ON TABLE public.crm_pipeline_summary TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
COMMIT;