DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.task_labels;
DROP TABLE IF EXISTS public.labels;
DROP TABLE IF EXISTS public.comments;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.project_members;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS reporting_user;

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

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE public.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    industry varchar(120),
    contact_email varchar(320),
    contact_phone varchar(40),
    headquarters_country varchar(3),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_name_unique UNIQUE (organization_name),
    CONSTRAINT organizations_timezone_nonempty CHECK (length(trim(timezone_name)) > 0)
);

CREATE TABLE public.users (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(120),
    username varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    job_title varchar(160),
    locale_code varchar(20) NOT NULL DEFAULT 'en-US',
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT users_username_unique UNIQUE (username),
    CONSTRAINT users_email_unique UNIQUE (email),
    CONSTRAINT users_email_nonempty CHECK (length(trim(email)) > 3)
);

CREATE TABLE public.projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_key varchar(30) NOT NULL,
    project_name varchar(200) NOT NULL,
    description text,
    status varchar(30) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    budget numeric(18,2),
    start_date date,
    target_date date,
    completed_at timestamptz,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_key_unique UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_valid CHECK (
        status IN ('planned', 'active', 'paused', 'completed', 'archived')
    ),
    CONSTRAINT projects_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_nonnegative CHECK (budget IS NULL OR budget >= 0),
    CONSTRAINT projects_dates_valid CHECK (
        target_date IS NULL
        OR start_date IS NULL
        OR target_date >= start_date
    )
);

CREATE TABLE public.project_members (
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    membership_role varchar(40) NOT NULL DEFAULT 'member',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    is_active boolean NOT NULL DEFAULT true,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_members_role_valid CHECK (
        membership_role IN ('owner', 'manager', 'member', 'observer')
    ),
    CONSTRAINT project_members_allocation_valid CHECK (
        allocation_percent > 0 AND allocation_percent <= 100
    ),
    CONSTRAINT project_members_dates_valid CHECK (
        left_at IS NULL OR left_at >= joined_at
    )
);

CREATE TABLE public.tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL,
    parent_task_id bigint,
    assigned_to bigint,
    task_key varchar(40) NOT NULL,
    title varchar(250) NOT NULL,
    details text,
    status varchar(30) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_at timestamptz,
    started_at timestamptz,
    completed_at timestamptz,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES public.tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_to)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT tasks_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_key_unique UNIQUE (project_id, task_key),
    CONSTRAINT tasks_title_nonempty CHECK (length(trim(title)) > 0),
    CONSTRAINT tasks_status_valid CHECK (
        status IN ('open', 'in_progress', 'blocked', 'review', 'completed', 'cancelled')
    ),
    CONSTRAINT tasks_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_valid CHECK (
        estimated_hours IS NULL OR estimated_hours >= 0
    ),
    CONSTRAINT tasks_actual_hours_valid CHECK (
        actual_hours IS NULL OR actual_hours >= 0
    )
);

CREATE TABLE public.comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL,
    author_id bigint NOT NULL,
    parent_comment_id bigint,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at timestamptz,
    CONSTRAINT comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES public.tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT comments_author_fk
        FOREIGN KEY (author_id)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT comments_parent_fk
        FOREIGN KEY (parent_comment_id)
        REFERENCES public.comments (comment_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT comments_body_nonempty CHECK (length(trim(comment_body)) > 0)
);

CREATE TABLE public.labels (
    label_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    label_name varchar(80) NOT NULL,
    label_color varchar(12) NOT NULL DEFAULT '#64748B',
    description varchar(300),
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT labels_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT labels_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT labels_name_unique UNIQUE (organization_id, label_name),
    CONSTRAINT labels_color_format CHECK (
        label_color ~ '^#[0-9A-Fa-f]{6}$'
    )
);

CREATE TABLE public.task_labels (
    task_id bigint NOT NULL,
    label_id bigint NOT NULL,
    applied_by bigint NOT NULL,
    applied_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, label_id),
    CONSTRAINT task_labels_task_fk
        FOREIGN KEY (task_id)
        REFERENCES public.tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_labels_label_fk
        FOREIGN KEY (label_id)
        REFERENCES public.labels (label_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_labels_user_fk
        FOREIGN KEY (applied_by)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.audit_logs (
    audit_id bigserial PRIMARY KEY,
    organization_id bigint,
    actor_user_id bigint,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    action_name varchar(80) NOT NULL,
    request_id uuid,
    source_ip varchar(45),
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_logs_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_logs_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_logs_entity_type_nonempty CHECK (
        length(trim(entity_type)) > 0
    ),
    CONSTRAINT audit_logs_action_nonempty CHECK (
        length(trim(action_name)) > 0
    )
);

CREATE TABLE public.invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_id bigint,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id)
        REFERENCES public.projects (project_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT invoices_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES public.users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
    ),
    CONSTRAINT invoices_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT invoices_amounts_nonnegative CHECK (
        subtotal >= 0 AND tax_amount >= 0 AND total_amount >= 0
    ),
    CONSTRAINT invoices_total_consistent CHECK (
        total_amount = subtotal + tax_amount
    ),
    CONSTRAINT invoices_dates_valid CHECK (
        due_date IS NULL OR due_date >= issue_date
    )
);

CREATE TABLE public.invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    task_id bigint,
    item_description varchar(300) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_task_fk
        FOREIGN KEY (task_id)
        REFERENCES public.tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT invoice_items_description_nonempty CHECK (
        length(trim(item_description)) > 0
    ),
    CONSTRAINT invoice_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT invoice_items_line_total_consistent CHECK (
        line_total = round((quantity * unit_price) - discount_amount, 2)
    )
);

CREATE INDEX projects_organization_status_idx
    ON public.projects (organization_id, status);

CREATE INDEX projects_target_date_idx
    ON public.projects (target_date);

CREATE INDEX users_organization_active_idx
    ON public.users (organization_id, is_active);

CREATE INDEX project_members_user_active_idx
    ON public.project_members (user_id, is_active);

CREATE INDEX tasks_project_status_priority_idx
    ON public.tasks (project_id, status, priority);

CREATE INDEX tasks_assigned_due_idx
    ON public.tasks (assigned_to, due_at);

CREATE INDEX tasks_parent_task_idx
    ON public.tasks (parent_task_id);

CREATE INDEX comments_task_created_idx
    ON public.comments (task_id, created_at);

CREATE INDEX labels_organization_name_idx
    ON public.labels (organization_id, label_name);

CREATE INDEX task_labels_label_idx
    ON public.task_labels (label_id);

CREATE INDEX audit_logs_organization_occurred_idx
    ON public.audit_logs (organization_id, occurred_at);

CREATE INDEX audit_logs_entity_lookup_idx
    ON public.audit_logs (entity_type, entity_id, occurred_at);

CREATE INDEX invoices_organization_status_idx
    ON public.invoices (organization_id, invoice_status);

CREATE INDEX invoices_due_date_idx
    ON public.invoices (due_date);

CREATE INDEX invoice_items_invoice_idx
    ON public.invoice_items (invoice_id);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.organizations,
       public.users,
       public.projects,
       public.project_members,
       public.tasks,
       public.comments,
       public.labels,
       public.task_labels,
       public.invoices,
       public.invoice_items
    TO app_writer;

GRANT SELECT
    ON public.organizations,
       public.users,
       public.projects,
       public.project_members,
       public.tasks,
       public.comments,
       public.labels,
       public.task_labels,
       public.invoices,
       public.invoice_items,
       public.audit_logs
    TO app_reader;

GRANT SELECT
    ON public.organizations,
       public.projects,
       public.tasks,
       public.invoices,
       public.invoice_items,
       public.audit_logs
    TO reporting_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_admin;

GRANT SELECT
    ON public.audit_logs
    TO app_admin;

GRANT app_reader TO reporting_user;
GRANT app_writer TO app_admin;