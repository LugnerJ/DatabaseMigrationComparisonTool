DROP FUNCTION IF EXISTS public.calculate_project_completion(bigint);

DROP INDEX IF EXISTS public.idx_audit_event_created_at;
DROP INDEX IF EXISTS public.idx_task_comment_task_id;
DROP INDEX IF EXISTS public.idx_project_task_status;
DROP INDEX IF EXISTS public.idx_project_task_assignee;
DROP INDEX IF EXISTS public.idx_project_member_user_id;
DROP INDEX IF EXISTS public.idx_project_owner_id;
DROP INDEX IF EXISTS public.idx_app_user_email;
DROP INDEX IF EXISTS public.idx_organization_code;

DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.task_comment;
DROP TABLE IF EXISTS public.project_task;
DROP TABLE IF EXISTS public.project_member;
DROP TABLE IF EXISTS public.project;
DROP TABLE IF EXISTS public.app_user;
DROP TABLE IF EXISTS public.organization;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_reader;

CREATE ROLE migration_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE public.organization (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    industry varchar(120),
    headquarters_country char(2),
    active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_organization_code
        UNIQUE (organization_code),
    CONSTRAINT ck_organization_code_format
        CHECK (
            organization_code = lower(organization_code)
            AND length(organization_code) BETWEEN 3 AND 40
        ),
    CONSTRAINT ck_organization_name_nonempty
        CHECK (
            length(btrim(organization_name)) >= 2
        )
);

CREATE TABLE public.app_user (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(160) NOT NULL,
    job_title varchar(160),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    account_status varchar(24) NOT NULL DEFAULT 'active',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    last_seen_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_app_user_organization
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT uq_app_user_organization_email
        UNIQUE (organization_id, email),
    CONSTRAINT ck_app_user_email_format
        CHECK (
            position('@' IN email) > 1
            AND position(
                '.' IN substring(
                    email
                    FROM position('@' IN email) + 1
                )
            ) > 1
        ),
    CONSTRAINT ck_app_user_status
        CHECK (
            account_status IN (
                'active',
                'invited',
                'suspended',
                'archived'
            )
        ),
    CONSTRAINT ck_app_user_display_name
        CHECK (
            length(btrim(display_name)) BETWEEN 1 AND 160
        )
);

CREATE TABLE public.project (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    project_key varchar(24) NOT NULL,
    project_name varchar(200) NOT NULL,
    project_description text,
    lifecycle_status varchar(24) NOT NULL DEFAULT 'planning',
    priority smallint NOT NULL DEFAULT 3,
    budget_amount numeric(18,2),
    budget_currency char(3),
    planned_start_date date,
    planned_end_date date,
    settings jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_organization
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_project_owner
        FOREIGN KEY (owner_id)
        REFERENCES public.app_user (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT uq_project_organization_key
        UNIQUE (organization_id, project_key),
    CONSTRAINT ck_project_key_format
        CHECK (
            project_key = upper(project_key)
            AND project_key ~ '^[A-Z][A-Z0-9_-]{1,23}$'
        ),
    CONSTRAINT ck_project_status
        CHECK (
            lifecycle_status IN (
                'planning',
                'active',
                'paused',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT ck_project_priority
        CHECK (
            priority BETWEEN 1 AND 5
        ),
    CONSTRAINT ck_project_budget
        CHECK (
            budget_amount IS NULL
            OR (
                budget_amount >= 0
                AND budget_currency IS NOT NULL
                AND budget_currency ~ '^[A-Z]{3}$'
            )
        ),
    CONSTRAINT ck_project_dates
        CHECK (
            planned_end_date IS NULL
            OR planned_start_date IS NULL
            OR planned_end_date >= planned_start_date
        )
);

CREATE TABLE public.project_member (
    project_member_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    member_role varchar(32) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    notification_preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT fk_project_member_project
        FOREIGN KEY (project_id)
        REFERENCES public.project (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_project_member_user
        FOREIGN KEY (user_id)
        REFERENCES public.app_user (user_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT uq_project_member_assignment
        UNIQUE (project_id, user_id),
    CONSTRAINT ck_project_member_role
        CHECK (
            member_role IN (
                'owner',
                'manager',
                'contributor',
                'observer'
            )
        ),
    CONSTRAINT ck_project_member_allocation
        CHECK (
            allocation_percent > 0
            AND allocation_percent <= 100
        ),
    CONSTRAINT ck_project_member_dates
        CHECK (
            left_at IS NULL
            OR left_at >= joined_at
        )
);

CREATE TABLE public.project_task (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL,
    parent_task_id bigint,
    assignee_id bigint,
    reporter_id bigint NOT NULL,
    task_key varchar(32) NOT NULL,
    title varchar(240) NOT NULL,
    task_description text,
    task_status varchar(24) NOT NULL DEFAULT 'backlog',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_date date,
    completed_at timestamptz,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    custom_fields jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_task_project
        FOREIGN KEY (project_id)
        REFERENCES public.project (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_project_task_parent
        FOREIGN KEY (parent_task_id)
        REFERENCES public.project_task (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_project_task_assignee
        FOREIGN KEY (assignee_id)
        REFERENCES public.app_user (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_project_task_reporter
        FOREIGN KEY (reporter_id)
        REFERENCES public.app_user (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT uq_project_task_key
        UNIQUE (project_id, task_key),
    CONSTRAINT ck_project_task_title
        CHECK (
            length(btrim(title)) BETWEEN 1 AND 240
        ),
    CONSTRAINT ck_project_task_status
        CHECK (
            task_status IN (
                'backlog',
                'ready',
                'in_progress',
                'blocked',
                'review',
                'done',
                'cancelled'
            )
        ),
    CONSTRAINT ck_project_task_priority
        CHECK (
            priority BETWEEN 1 AND 5
        ),
    CONSTRAINT ck_project_task_hours
        CHECK (
            (estimated_hours IS NULL OR estimated_hours >= 0)
            AND (actual_hours IS NULL OR actual_hours >= 0)
        ),
    CONSTRAINT ck_project_task_completion
        CHECK (
            (task_status = 'done' AND completed_at IS NOT NULL)
            OR task_status <> 'done'
        )
);

CREATE TABLE public.task_comment (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL,
    author_id bigint NOT NULL,
    comment_body text NOT NULL,
    body_format varchar(16) NOT NULL DEFAULT 'plain',
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_comment_task
        FOREIGN KEY (task_id)
        REFERENCES public.project_task (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_task_comment_author
        FOREIGN KEY (author_id)
        REFERENCES public.app_user (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT ck_task_comment_body
        CHECK (
            length(btrim(comment_body)) BETWEEN 1 AND 20000
        ),
    CONSTRAINT ck_task_comment_format
        CHECK (
            body_format IN ('plain', 'markdown')
        )
);

CREATE TABLE public.audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    actor_id bigint,
    entity_type varchar(64) NOT NULL,
    entity_id bigint,
    event_name varchar(120) NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    request_identifier varchar(128),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_event_organization
        FOREIGN KEY (organization_id)
        REFERENCES public.organization (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_audit_event_actor
        FOREIGN KEY (actor_id)
        REFERENCES public.app_user (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT ck_audit_event_entity_type
        CHECK (
            length(btrim(entity_type)) BETWEEN 1 AND 64
        ),
    CONSTRAINT ck_audit_event_name
        CHECK (
            length(btrim(event_name)) BETWEEN 1 AND 120
        )
);

CREATE INDEX idx_organization_code
    ON public.organization (organization_code);

CREATE INDEX idx_app_user_email
    ON public.app_user (lower(email));

CREATE INDEX idx_project_owner_id
    ON public.project (owner_id, lifecycle_status);

CREATE INDEX idx_project_member_user_id
    ON public.project_member (user_id, project_id);

CREATE INDEX idx_project_task_status
    ON public.project_task (project_id, task_status, priority);

CREATE INDEX idx_project_task_assignee
    ON public.project_task (assignee_id, task_status)
    WHERE assignee_id IS NOT NULL;

CREATE INDEX idx_task_comment_task_id
    ON public.task_comment (task_id, created_at DESC);

CREATE INDEX idx_audit_event_created_at
    ON public.audit_event (organization_id, occurred_at DESC);

CREATE FUNCTION public.calculate_project_completion(input_project_id bigint)
RETURNS numeric(7,2)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        ROUND(
            100.0 * SUM(
                CASE
                    WHEN task_status = 'done' THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(*), 0),
            2
        ),
        0.00
    )
    FROM public.project_task
    WHERE project_id = input_project_id
$function$;

REVOKE ALL ON TABLE public.organization FROM PUBLIC;
REVOKE ALL ON TABLE public.app_user FROM PUBLIC;
REVOKE ALL ON TABLE public.project FROM PUBLIC;
REVOKE ALL ON TABLE public.project_member FROM PUBLIC;
REVOKE ALL ON TABLE public.project_task FROM PUBLIC;
REVOKE ALL ON TABLE public.task_comment FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE public.organization TO migration_reader;
GRANT SELECT ON TABLE public.app_user TO migration_reader;
GRANT SELECT ON TABLE public.project TO migration_reader;
GRANT SELECT ON TABLE public.project_member TO migration_reader;
GRANT SELECT ON TABLE public.project_task TO migration_reader;
GRANT SELECT ON TABLE public.task_comment TO migration_reader;
GRANT SELECT ON TABLE public.audit_event TO migration_reader;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.organization
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.app_user
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.project
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.project_member
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.project_task
    TO migration_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.task_comment
    TO migration_writer;

GRANT SELECT, INSERT
    ON TABLE public.audit_event
    TO migration_writer;

GRANT ALL PRIVILEGES
    ON TABLE public.organization
    TO migration_admin;

GRANT ALL PRIVILEGES
    ON TABLE public.app_user
    TO migration_admin;

GRANT ALL PRIVILEGES
    ON TABLE public.project
    TO migration_admin;

GRANT ALL PRIVILEGES
    ON TABLE public.project_member
    TO migration_admin;

GRANT ALL PRIVILEGES
    ON TABLE public.project_task
    TO migration_admin;

GRANT ALL PRIVILEGES
    ON TABLE public.task_comment
    TO migration_admin;

GRANT ALL PRIVILEGES
    ON TABLE public.audit_event
    TO migration_admin;

GRANT USAGE, SELECT
    ON SEQUENCE public.organization_organization_id_seq
    TO migration_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.app_user_user_id_seq
    TO migration_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.project_project_id_seq
    TO migration_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.project_member_project_member_id_seq
    TO migration_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.project_task_task_id_seq
    TO migration_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.task_comment_comment_id_seq
    TO migration_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.audit_event_audit_event_id_seq
    TO migration_writer;

GRANT ALL PRIVILEGES
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_admin;

GRANT EXECUTE
    ON FUNCTION public.calculate_project_completion(bigint)
    TO migration_reader;

GRANT EXECUTE
    ON FUNCTION public.calculate_project_completion(bigint)
    TO migration_writer;

GRANT EXECUTE
    ON FUNCTION public.calculate_project_completion(bigint)
    TO migration_admin;

GRANT migration_reader TO migration_writer;

GRANT migration_writer TO migration_admin;