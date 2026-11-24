DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_user_role;
CREATE ROLE app_admin_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SEQUENCE IF EXISTS ledger_sequence;
CREATE SEQUENCE ledger_sequence
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    MAXVALUE 999999;

DROP TABLE IF EXISTS financial_event_feed;
DROP TABLE IF EXISTS event_participants;
DROP TABLE IF EXISTS reconciliation_requests;
DROP TABLE IF EXISTS audit_entries;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS ledgers;
DROP TABLE IF EXISTS organizations;

CREATE TABLE organizations (
    organization_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    registered_name TEXT NOT NULL
        CHECK (char_length(trim(both ' ' from registered_name)) > 0),
    domain_name TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC'),
    metadata JSON
);

CREATE INDEX idx_organizations_created_at ON organizations (created_at);

CREATE TABLE ledgers (
    ledger_id BIGINT PRIMARY KEY DEFAULT nextval('ledger_sequence'),
    organization_id UUID NOT NULL
        REFERENCES organizations(organization_id) ON UPDATE CASCADE,
    ledger_name TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active',
    total_balance NUMERIC(30,6) NOT NULL DEFAULT 0.0,
    checkpoint_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('minute', now() AT TIME ZONE 'UTC')
);

CREATE INDEX idx_ledgers_organization_id ON ledgers (organization_id);
CREATE INDEX idx_ledgers_status_balance ON ledgers (status, total_balance);

ALTER TABLE ledgers
    ADD CONSTRAINT uniq_org_ledgername UNIQUE (organization_id, ledger_name);

CREATE TABLE accounts (
    account_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ledger_id BIGINT NOT NULL
        REFERENCES ledgers(ledger_id) ON UPDATE CASCADE,
    account_reference TEXT NOT NULL,
    account_type TEXT NOT NULL
        CHECK (account_type IN ('asset','liability','equity','revenue','expense')),
    opening_balance NUMERIC(30,6) NOT NULL DEFAULT 0.0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    account_metadata JSON,
    created_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC')
);

CREATE INDEX idx_accounts_ledger_reference ON accounts (ledger_id, account_reference);

CREATE TABLE transactions (
    transaction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ledger_id BIGINT NOT NULL
        REFERENCES ledgers(ledger_id) ON UPDATE CASCADE,
    debit_account_id UUID NOT NULL
        REFERENCES accounts(account_id),
    credit_account_id UUID NOT NULL
        REFERENCES accounts(account_id),
    amount NUMERIC(30,6) NOT NULL CHECK (amount > 0),
    currency TEXT NOT NULL DEFAULT 'USD',
    transaction_reference TEXT NOT NULL UNIQUE,
    processed_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC'),
    collateral_info TEXT NOT NULL
        DEFAULT concat(
            'COLLAT-',
            lpad(floor(random() * 1000000)::text, 6, '0'),
            '-',
            substring(md5(clock_timestamp()::text), 1, 8)
        )
);

CREATE INDEX idx_transactions_ledger_accounts_amount ON transactions
    (ledger_id, debit_account_id, credit_account_id, amount);

CREATE TABLE audit_entries (
    audit_id BIGSERIAL PRIMARY KEY,
    transaction_id UUID NOT NULL
        REFERENCES transactions(transaction_id) ON DELETE CASCADE,
    auditor_role TEXT NOT NULL,
    audit_timestamp TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC'),
    audit_comment TEXT NOT NULL DEFAULT 'INITIALIZED',
    audit_payload TEXT NOT NULL DEFAULT ''
);

CREATE INDEX idx_audit_entries_transaction ON audit_entries (transaction_id);

CREATE TABLE reconciliation_requests (
    request_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ledger_id BIGINT NOT NULL
        REFERENCES ledgers(ledger_id),
    requested_by TEXT NOT NULL,
    request_payload TEXT NOT NULL,
    request_state TEXT NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC')
);

CREATE INDEX idx_reconciliation_requests_ledger_state ON reconciliation_requests
    (ledger_id, request_state);

CREATE TABLE event_participants (
    participant_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_type TEXT NOT NULL,
    participant_name TEXT NOT NULL,
    participant_metadata TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC')
);

CREATE INDEX idx_event_participants_type_name ON event_participants
    (event_type, participant_name);

CREATE TABLE financial_event_feed (
    feed_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reconciliation_request_id UUID
        REFERENCES reconciliation_requests(request_id),
    transaction_id UUID
        REFERENCES transactions(transaction_id),
    event_indicator TEXT NOT NULL,
    event_payload TEXT NOT NULL,
    event_created_at TIMESTAMPTZ NOT NULL
        DEFAULT date_trunc('second', now() AT TIME ZONE 'UTC'),
    composite_key TEXT NOT NULL DEFAULT ''
);

CREATE INDEX idx_financial_event_feed_indicator ON financial_event_feed
    (event_indicator);
CREATE INDEX idx_financial_event_feed_refs ON financial_event_feed
    (reconciliation_request_id, transaction_id);

GRANT SELECT, INSERT, UPDATE ON organizations TO app_admin_role;
GRANT SELECT ON organizations TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ledgers TO app_admin_role;
GRANT SELECT ON ledgers TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON accounts TO app_admin_role;
GRANT SELECT ON accounts TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON transactions TO app_admin_role;
GRANT SELECT ON transactions TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_entries TO app_admin_role;
GRANT SELECT ON audit_entries TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON reconciliation_requests TO app_admin_role;
GRANT SELECT ON reconciliation_requests TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON event_participants TO app_admin_role;
GRANT SELECT ON event_participants TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON financial_event_feed TO app_admin_role;
GRANT SELECT ON financial_event_feed TO app_user_role;