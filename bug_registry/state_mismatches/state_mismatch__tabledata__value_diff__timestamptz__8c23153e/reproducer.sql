-- Reproducer for state_mismatch__tabledata__value_diff__timestamptz__8c23153e
-- Signature: STATE_MISMATCH|tableData|VALUE_DIFF|timestamptz
-- Reduced from V20260923_083806__.sql: 77 -> 2 statements, 229 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE db_organizations (
    org_id bigint,
    legal_name varchar(255),
    trade_name varchar(255),
    tax_identifier varchar(50),
    registration_number varchar(100),
    headquarters_address text,
    billing_email varchar(255),
    is_tax_exempt boolean,
    annual_revenue_currency varchar(3),
    established_on date,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);

INSERT INTO db_organizations (org_id, legal_name, trade_name, tax_identifier, registration_number, headquarters_address, billing_email, is_tax_exempt, annual_revenue_currency, established_on, created_at, updated_at)
VALUES
(101, 'Global Conglomerate Industries Inc.', 'Global Dynamics', 'US-998877665-A', 'REG-10928374', '100 Innovation Way, Suite 400, Tech City, CA 94016', 'finance@globaldynamics.io', false, 'USD', '2010-05-15', CURRENT_TIMESTAMP - interval '100 days', CURRENT_TIMESTAMP - interval '100 days'),
(102, 'Sovereign Logistics Group Ltd.', 'Sovereign Shipping', 'UK-GB123456789', 'REG-88273619', 'Warehouse 12, Portside Road, Southampton, UK', 'billing@sovereignlogistics.co.uk', false, 'GBP', '2015-09-01', CURRENT_TIMESTAMP - interval '80 days', CURRENT_TIMESTAMP - interval '80 days');
