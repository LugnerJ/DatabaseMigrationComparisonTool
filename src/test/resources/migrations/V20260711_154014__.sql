DROP TABLE IF EXISTS public.event_tags CASCADE;
DROP TABLE IF EXISTS public.audit_entries CASCADE;
DROP TABLE IF EXISTS public.user_preferences CASCADE;
DROP TABLE IF EXISTS public.event_logs CASCADE;
DROP TABLE IF EXISTS public.sessions CASCADE;
DROP TABLE IF EXISTS public.accounts CASCADE;
DROP TABLE IF EXISTS public.service_catalog CASCADE;
DROP TABLE IF EXISTS public.service_user_assignments CASCADE;
DROP TABLE IF EXISTS public.app_users CASCADE;
DROP ROLE IF EXISTS reporting_agent;
DROP ROLE IF EXISTS support_agent;
DROP ROLE IF EXISTS analytics_agent;
DROP ROLE IF EXISTS integration_owner;
CREATE ROLE reporting_agent LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE support_agent LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE analytics_agent LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE integration_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE TABLE public.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    display_name TEXT,
    timezone TEXT NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_seen TIMESTAMPTZ NOT NULL DEFAULT (now() - INTERVAL '5 minutes'),
    preferences JSON NOT NULL DEFAULT ('{"newsletter":true,"timezone":"UTC","region":"global"}')::json,
    security_token TEXT NOT NULL DEFAULT (md5(random()::text || clock_timestamp()::text)),
    original_source TEXT NOT NULL DEFAULT 'migration',
    profile_summary TEXT DEFAULT 'Awaiting personalized narrative',
    visibility_scope TEXT NOT NULL DEFAULT (
        CASE
            WHEN extract('dow' FROM now()) IN (0,6) THEN 'weekend'
            ELSE 'weekday'
        END
    ),
    adaptation_flag TEXT NOT NULL DEFAULT (
        CASE
            WHEN now()::time BETWEEN '18:00'::time AND '23:59'::time THEN 'evening'
            ELSE 'standard'
        END
    )
);
CREATE TABLE public.accounts (
    account_id BIGSERIAL PRIMARY KEY,
    owner_user_id BIGINT NOT NULL REFERENCES public.app_users(user_id),
    external_reference TEXT,
    account_name TEXT NOT NULL,
    account_type TEXT NOT NULL DEFAULT 'standard',
    status TEXT NOT NULL DEFAULT (
        CASE
            WHEN now()::DATE >= '2022-01-01'::DATE THEN 'active'
            WHEN now()::DATE >= '2021-01-01'::DATE THEN 'onboarding'
            ELSE 'pending'
        END
    ),
    balance NUMERIC(18,4) NOT NULL DEFAULT round((((random() * 10000)::numeric) + (((floor(random() * 100)::numeric) / 10)))::numeric, 4),
    credit_limit NUMERIC(18,4) NOT NULL DEFAULT GREATEST(round(((random() * 800)::numeric), 4), 100::numeric),
    metadata JSON NOT NULL DEFAULT (
        json_build_object
            ('tier', 'standard', 'created_by', current_user, 'flags', json_build_array())
    )::json,
    last_reconciled TIMESTAMPTZ NOT NULL DEFAULT (now() - INTERVAL '1 day'),
    risk_score INTEGER NOT NULL DEFAULT (floor(random() * 100)::int),
    remarks TEXT,
    CONSTRAINT accounts_owner_type_unique UNIQUE (owner_user_id, account_type)
);
CREATE TABLE public.sessions (
    session_id UUID PRIMARY KEY DEFAULT (md5(random()::text || clock_timestamp()::text)::uuid),
    user_id BIGINT NOT NULL REFERENCES public.app_users(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (now() + INTERVAL '1 hour'),
    client_app TEXT NOT NULL DEFAULT 'web',
    ip_address TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    context JSON NOT NULL DEFAULT ('{}')::json,
    receiver_signature TEXT NOT NULL DEFAULT md5(clock_timestamp()::text || random()::text),
    trust_score INTEGER NOT NULL DEFAULT (70 + floor(random() * 20)::int),
    active_channel TEXT NOT NULL DEFAULT (
        CASE
            WHEN now()::time BETWEEN '06:00'::time AND '18:00'::time THEN 'daytime'
            ELSE 'nighttime'
        END
    )
);
CREATE TABLE public.event_logs (
    event_id BIGSERIAL PRIMARY KEY,
    session_id UUID NOT NULL REFERENCES public.sessions(session_id),
    event_name TEXT NOT NULL,
    payload JSON,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    severity INTEGER NOT NULL DEFAULT (1 + floor(random() * 5)::int),
    region TEXT NOT NULL DEFAULT (
        CASE
            WHEN date_part('hour', now()) BETWEEN 6 AND 18 THEN 'day'
            ELSE 'night'
        END
    ),
    meta_hash TEXT NOT NULL DEFAULT md5(clock_timestamp()::text || random()::text),
    supplemental_info TEXT,
    source_system TEXT NOT NULL DEFAULT 'migration',
    is_suppressed BOOLEAN NOT NULL DEFAULT FALSE,
    notes TEXT,
    calculated_metric NUMERIC(9,6) NOT NULL DEFAULT round((
        (
            (random() * 2)::numeric
            + ((extract(epoch FROM now())::numeric / 86400)::numeric)
            - ((floor(random() * 10)::numeric) / 7)
        )::numeric
    )::numeric, 6),
    aggregated_flag BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT event_logs_severity_range CHECK (severity BETWEEN 1 AND 5)
);
CREATE TABLE public.event_tags (
    tag_id BIGSERIAL PRIMARY KEY,
    event_id BIGINT NOT NULL REFERENCES public.event_logs(event_id),
    tag_key TEXT NOT NULL,
    tag_value TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    path TEXT NOT NULL DEFAULT regexp_replace(md5(clock_timestamp()::text), '[^a-zA-Z0-9]', '_', 'g'),
    notes TEXT,
    context_hint TEXT NOT NULL DEFAULT 'secondary-layer',
    tag_score NUMERIC(5,3) NOT NULL DEFAULT round(random()::numeric, 3),
    CONSTRAINT event_tags_unique_key UNIQUE (event_id, tag_key, tag_value)
);
CREATE TABLE public.audit_entries (
    audit_id BIGSERIAL PRIMARY KEY,
    reference_account_id BIGINT REFERENCES public.accounts(account_id),
    event_id BIGINT REFERENCES public.event_logs(event_id),
    action TEXT NOT NULL,
    performed_by BIGINT REFERENCES public.app_users(user_id),
    performed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    detail JSON NOT NULL DEFAULT ('{}')::json,
    severity_level TEXT NOT NULL DEFAULT (
        CASE
            WHEN extract(epoch FROM now()) > 0 THEN 'notice'
            ELSE 'notice'
        END
    ),
    outcome TEXT,
    origin_ip TEXT,
    duration_interval INTERVAL NOT NULL DEFAULT '0 seconds',
    notes TEXT,
    workflow_state TEXT NOT NULL DEFAULT (
        CASE
            WHEN now()::time BETWEEN '00:00'::time AND '06:00'::time THEN 'night'
            ELSE 'operational'
        END
    ),
    integrity_hash TEXT NOT NULL DEFAULT md5((now() || current_user)::text),
    CONSTRAINT audit_entries_severity_allowed CHECK (severity_level IN ('notice','warning','critical'))
);
CREATE TABLE public.user_preferences (
    pref_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES public.app_users(user_id),
    preference_key TEXT NOT NULL,
    preference_value JSON NOT NULL DEFAULT ('{}')::json,
    is_favorite BOOLEAN NOT NULL DEFAULT FALSE,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    score NUMERIC(5,2) NOT NULL DEFAULT round(((random() * 100)::numeric), 2),
    source_trace TEXT NOT NULL DEFAULT (
        'preference_' || to_char(now(), 'YYYYMMDDHH24MISS') || '_' || left(md5(random()::text), 6)
    ),
    CONSTRAINT user_preferences_unique_key UNIQUE (user_id, preference_key),
    CONSTRAINT user_preferences_score_range CHECK (score >= 0 AND score <= 100)
);
CREATE TABLE public.service_catalog (
    service_id BIGSERIAL PRIMARY KEY,
    service_name TEXT NOT NULL,
    service_description TEXT,
    default_owner_account BIGINT REFERENCES public.accounts(account_id),
    is_public BOOLEAN NOT NULL DEFAULT TRUE,
    created_on TIMESTAMPTZ NOT NULL DEFAULT now(),
    complexity_level INTEGER NOT NULL DEFAULT (
        CAST(
            GREATEST(
                LEAST(floor(random() * 10)::int + 1, 10),
                1
            ) AS INTEGER
        )
    ),
    config JSON NOT NULL DEFAULT (
        (
            '{
                "pipeline": ["validate","authorize","execute"],
                "timeouts": {"short":30,"medium":120,"long":3600},
                "logging": {"level":"info","destination":"central"}
            }'
        )::json
    ),
    metadata JSON NOT NULL DEFAULT (
        (
            '{
                "created_via":"migration",
                "importance":"standard",
                "tier":"silver"
            }'
        )::json
    ),
    readiness_flag TEXT NOT NULL DEFAULT 'ready',
    audit_note TEXT NOT NULL DEFAULT 'catalog entry created through migration'
);
CREATE TABLE public.service_user_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    service_id BIGINT NOT NULL REFERENCES public.service_catalog(service_id),
    user_id BIGINT NOT NULL REFERENCES public.app_users(user_id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    role_label TEXT NOT NULL DEFAULT 'contributor',
    engagement_score NUMERIC(5,2) NOT NULL DEFAULT round(((random() * 50)::numeric), 2),
    last_reviewed TIMESTAMPTZ NOT NULL DEFAULT (now() - INTERVAL '2 days'),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    notes TEXT
);
CREATE INDEX idx_accounts_owner_type ON public.accounts (owner_user_id, account_type);
CREATE INDEX idx_sessions_user_active ON public.sessions (user_id, is_active);
CREATE INDEX idx_event_logs_session_time ON public.event_logs (session_id, recorded_at DESC);
CREATE INDEX idx_user_preferences_user_pref ON public.user_preferences (user_id, preference_key);
CREATE INDEX idx_service_catalog_default_owner ON public.service_catalog (default_owner_account, is_public);
CREATE INDEX idx_service_user_assignments_service_user ON public.service_user_assignments (service_id, user_id);
GRANT SELECT, INSERT, UPDATE ON public.app_users, public.user_preferences TO support_agent;
GRANT SELECT ON public.event_logs, public.event_tags, public.accounts, public.sessions, public.audit_entries TO reporting_agent;
GRANT SELECT, UPDATE ON public.accounts, public.audit_entries TO support_agent;
GRANT SELECT, INSERT, UPDATE ON public.service_catalog TO analytics_agent;
GRANT SELECT ON public.service_catalog TO reporting_agent;
GRANT SELECT, INSERT, UPDATE ON public.service_user_assignments TO integration_owner;