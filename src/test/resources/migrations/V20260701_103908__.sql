CREATE SCHEMA operations;
CREATE USER ops_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ops_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE operations.staff (
    id BIGSERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    role TEXT NOT NULL DEFAULT 'team_member',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE operations.accounts (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id BIGINT NOT NULL REFERENCES operations.staff(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE operations.projects (
    id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES operations.accounts(id),
    name TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'planning',
    budget NUMERIC(14,2),
    start_date DATE,
    end_date DATE,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE operations.tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES operations.projects(id),
    assigned_to BIGINT REFERENCES operations.staff(id),
    title TEXT NOT NULL,
    details TEXT,
    priority SMALLINT NOT NULL DEFAULT 3,
    due_date DATE,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE operations.attachments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES operations.tasks(id),
    filename TEXT NOT NULL,
    url TEXT NOT NULL,
    uploaded_by BIGINT REFERENCES operations.staff(id),
    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE operations.comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES operations.tasks(id),
    commenter BIGINT NOT NULL REFERENCES operations.staff(id),
    comment TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
GRANT USAGE ON SCHEMA operations TO ops_admin, ops_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE operations.staff TO ops_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE operations.accounts TO ops_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE operations.projects TO ops_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE operations.tasks TO ops_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE operations.attachments TO ops_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE operations.comments TO ops_admin;
GRANT SELECT ON TABLE operations.staff TO ops_readonly;
GRANT SELECT ON TABLE operations.accounts TO ops_readonly;
GRANT SELECT ON TABLE operations.projects TO ops_readonly;
GRANT SELECT ON TABLE operations.tasks TO ops_readonly;
GRANT SELECT ON TABLE operations.attachments TO ops_readonly;
GRANT SELECT ON TABLE operations.comments TO ops_readonly