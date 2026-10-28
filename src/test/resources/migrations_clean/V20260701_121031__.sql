CREATE ROLE read_only_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_write_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst NOLOGIN;
CREATE SCHEMA IF NOT EXISTS app;
CREATE TABLE IF NOT EXISTS app.accounts (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS app.account_settings (
    account_id BIGINT PRIMARY KEY REFERENCES app.accounts(id) ON DELETE CASCADE,
    settings JSON NOT NULL DEFAULT '{}'::JSON
);
CREATE TABLE IF NOT EXISTS app.transactions (
    id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES app.accounts(id) ON DELETE CASCADE,
    amount NUMERIC(10,2) NOT NULL,
    transaction_date DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE IF NOT EXISTS app.logs (
    id BIGSERIAL PRIMARY KEY,
    transaction_id BIGINT NOT NULL REFERENCES app.transactions(id) ON DELETE CASCADE,
    log_level TEXT NOT NULL,
    message TEXT NOT NULL,
    logged_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS app.tags (
    id BIGSERIAL PRIMARY KEY,
    name TEXT UNIQUE NOT NULL
);
CREATE TABLE IF NOT EXISTS app.transaction_tags (
    transaction_id BIGINT NOT NULL REFERENCES app.transactions(id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES app.tags(id) ON DELETE CASCADE,
    PRIMARY KEY (transaction_id, tag_id)
);
CREATE TABLE IF NOT EXISTS app.audit (
    object_type TEXT NOT NULL,
    object_id BIGINT NOT NULL,
    changed_by TEXT NOT NULL,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    change_details JSON NOT NULL,
    PRIMARY KEY (object_type, object_id, changed_at)
);
GRANT analyst TO read_only_user, read_write_user;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO read_only_user, read_write_user, admin_user, analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO read_only_user, analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA app TO read_write_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO admin_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app TO read_only_user, analyst;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app TO read_write_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO admin_user