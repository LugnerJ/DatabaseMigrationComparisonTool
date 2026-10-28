DROP SCHEMA IF EXISTS enterprise_core CASCADE;
DROP ROLE IF EXISTS enterprise_reader;
DROP ROLE IF EXISTS enterprise_writer;
DROP ROLE IF EXISTS enterprise_admin;

CREATE USER enterprise_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER enterprise_writer WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER enterprise_reader WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

CREATE SCHEMA enterprise_core;

REVOKE ALL ON SCHEMA enterprise_core FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise_core TO enterprise_admin;
GRANT USAGE ON SCHEMA enterprise_core TO enterprise_writer;
GRANT USAGE ON SCHEMA enterprise_core TO enterprise_reader;

CREATE TABLE enterprise_core.reference_currency (
    currency_id BIGSERIAL PRIMARY KEY,
    currency_code VARCHAR(3) NOT NULL UNIQUE,
    currency_name VARCHAR(80) NOT NULL,
    symbol VARCHAR(8) NOT NULL,
    decimal_precision INTEGER NOT NULL DEFAULT 2,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT reference_currency_decimal_precision_chk
        CHECK (decimal_precision >= 0 AND decimal_precision <= 6)
);

CREATE TABLE enterprise_core.countries (
    country_id BIGSERIAL PRIMARY KEY,
    iso_code VARCHAR(2) NOT NULL UNIQUE,
    iso_code_three VARCHAR(3) NOT NULL UNIQUE,
    country_name VARCHAR(120) NOT NULL,
    phone_prefix VARCHAR(12) NOT NULL,
    default_currency_id BIGINT NOT NULL,
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT countries_default_currency_fk
        FOREIGN KEY (default_currency_id)
        REFERENCES enterprise_core.reference_currency(currency_id)
        ON DELETE RESTRICT
);

CREATE TABLE enterprise_core.regions (
    region_id BIGSERIAL PRIMARY KEY,
    country_id BIGINT NOT NULL,
    region_code VARCHAR(20) NOT NULL,
    region_name VARCHAR(150) NOT NULL,
    tax_label VARCHAR(50) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT regions_country_fk
        FOREIGN KEY (country_id)
        REFERENCES enterprise_core.countries(country_id)
        ON DELETE CASCADE,
    CONSTRAINT regions_country_region_code_uk
        UNIQUE (country_id, region_code),
    CONSTRAINT regions_tax_rate_chk
        CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000)
);

CREATE TABLE enterprise_core.offices (
    office_id BIGSERIAL PRIMARY KEY,
    region_id BIGINT NOT NULL,
    office_code VARCHAR(20) NOT NULL UNIQUE,
    office_name VARCHAR(200) NOT NULL,
    street_line_1 VARCHAR(200) NOT NULL,
    street_line_2 VARCHAR(200),
    postal_code VARCHAR(20) NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL,
    opened_on DATE NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT offices_region_fk
        FOREIGN KEY (region_id)
        REFERENCES enterprise_core.regions(region_id)
        ON DELETE RESTRICT
);

CREATE TABLE enterprise_core.departments (
    department_id BIGSERIAL PRIMARY KEY,
    office_id BIGINT NOT NULL,
    department_code VARCHAR(30) NOT NULL,
    department_name VARCHAR(180) NOT NULL,
    cost_center VARCHAR(40) NOT NULL,
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_office_fk
        FOREIGN KEY (office_id)
        REFERENCES enterprise_core.offices(office_id)
        ON DELETE RESTRICT,
    CONSTRAINT departments_office_code_uk
        UNIQUE (office_id, department_code),
    CONSTRAINT departments_annual_budget_chk
        CHECK (annual_budget >= 0.00)
);

CREATE TABLE enterprise_core.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL,
    employee_number VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    corporate_email VARCHAR(250) NOT NULL UNIQUE,
    work_phone VARCHAR(40),
    hire_date DATE NOT NULL,
    termination_date DATE,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    base_salary NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    bonus_target_pct NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    manager_employee_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employees_department_fk
        FOREIGN KEY (department_id)
        REFERENCES enterprise_core.departments(department_id)
        ON DELETE RESTRICT,
    CONSTRAINT employees_manager_fk
        FOREIGN KEY (manager_employee_id)
        REFERENCES enterprise_core.employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT employees_base_salary_chk
        CHECK (base_salary >= 0.00),
    CONSTRAINT employees_bonus_target_pct_chk
        CHECK (bonus_target_pct >= 0.0000 AND bonus_target_pct <= 5.0000),
    CONSTRAINT employees_dates_chk
        CHECK (termination_date IS NULL OR termination_date >= hire_date)
);

CREATE TABLE enterprise_core.clients (
    client_id BIGSERIAL PRIMARY KEY,
    region_id BIGINT NOT NULL,
    legal_name VARCHAR(250) NOT NULL,
    display_name VARCHAR(250) NOT NULL,
    registration_number VARCHAR(80),
    billing_email VARCHAR(250),
    primary_contact_name VARCHAR(160),
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    risk_tier VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    onboarded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT clients_region_fk
        FOREIGN KEY (region_id)
        REFERENCES enterprise_core.regions(region_id)
        ON DELETE RESTRICT,
    CONSTRAINT clients_credit_limit_chk
        CHECK (credit_limit >= 0.00)
);

CREATE TABLE enterprise_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    project_code VARCHAR(40) NOT NULL UNIQUE,
    project_name VARCHAR(250) NOT NULL,
    project_description TEXT NOT NULL,
    billable_currency_id BIGINT NOT NULL,
    planned_start_date DATE NOT NULL,
    planned_end_date DATE,
    actual_start_date DATE,
    actual_end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    estimated_revenue NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    estimated_cost NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_client_fk
        FOREIGN KEY (client_id)
        REFERENCES enterprise_core.clients(client_id)
        ON DELETE RESTRICT,
    CONSTRAINT projects_department_fk
        FOREIGN KEY (department_id)
        REFERENCES enterprise_core.departments(department_id)
        ON DELETE RESTRICT,
    CONSTRAINT projects_currency_fk
        FOREIGN KEY (billable_currency_id)
        REFERENCES enterprise_core.reference_currency(currency_id)
        ON DELETE RESTRICT,
    CONSTRAINT projects_date_window_chk
        CHECK (
            planned_end_date IS NULL
            OR planned_end_date >= planned_start_date
        ),
    CONSTRAINT projects_estimates_chk
        CHECK (
            estimated_revenue >= 0.00
            AND estimated_cost >= 0.00
        )
);

CREATE TABLE enterprise_core.project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    allocation_pct NUMERIC(7,4) NOT NULL DEFAULT 1.0000,
    hourly_rate NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES enterprise_core.projects(project_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_employee_fk
        FOREIGN KEY (employee_id)
        REFERENCES enterprise_core.employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT project_members_project_employee_uk
        UNIQUE (project_id, employee_id),
    CONSTRAINT project_members_allocation_chk
        CHECK (allocation_pct > 0.0000 AND allocation_pct <= 2.0000),
    CONSTRAINT project_members_hourly_rate_chk
        CHECK (hourly_rate >= 0.00),
    CONSTRAINT project_members_dates_chk
        CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date)
);

CREATE TABLE enterprise_core.contracts (
    contract_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    contract_number VARCHAR(60) NOT NULL UNIQUE,
    contract_title VARCHAR(250) NOT NULL,
    signature_date DATE NOT NULL,
    effective_start_date DATE NOT NULL,
    effective_end_date DATE,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    billing_frequency VARCHAR(30) NOT NULL DEFAULT 'MONTHLY',
    max_liability_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    retention_pct NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT contracts_project_fk
        FOREIGN KEY (project_id)
        REFERENCES enterprise_core.projects(project_id)
        ON DELETE RESTRICT,
    CONSTRAINT contracts_payment_terms_chk
        CHECK (payment_terms_days > 0 AND payment_terms_days <= 365),
    CONSTRAINT contracts_max_liability_chk
        CHECK (max_liability_amount >= 0.00),
    CONSTRAINT contracts_retention_chk
        CHECK (retention_pct >= 0.0000 AND retention_pct <= 1.0000),
    CONSTRAINT contracts_date_range_chk
        CHECK (effective_end_date IS NULL OR effective_end_date >= effective_start_date)
);

CREATE TABLE enterprise_core.contract_items (
    contract_item_id BIGSERIAL PRIMARY KEY,
    contract_id BIGINT NOT NULL,
    item_sequence INTEGER NOT NULL,
    service_code VARCHAR(40) NOT NULL,
    service_name VARCHAR(200) NOT NULL,
    service_description TEXT NOT NULL,
    quantity NUMERIC(18,4) NOT NULL DEFAULT 1.0000,
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_pct NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT contract_items_contract_fk
        FOREIGN KEY (contract_id)
        REFERENCES enterprise_core.contracts(contract_id)
        ON DELETE CASCADE,
    CONSTRAINT contract_items_contract_sequence_uk
        UNIQUE (contract_id, item_sequence),
    CONSTRAINT contract_items_quantity_chk
        CHECK (quantity > 0.0000),
    CONSTRAINT contract_items_unit_price_chk
        CHECK (unit_price >= 0.00),
    CONSTRAINT contract_items_discount_chk
        CHECK (discount_pct >= 0.0000 AND discount_pct <= 1.0000),
    CONSTRAINT contract_items_tax_chk
        CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000)
);

CREATE TABLE enterprise_core.time_entries (
    time_entry_id BIGSERIAL PRIMARY KEY,
    project_member_id BIGINT NOT NULL,
    work_date DATE NOT NULL,
    hours_worked NUMERIC(8,2) NOT NULL,
    overtime_hours NUMERIC(8,2) NOT NULL DEFAULT 0.00,
    billable_hours NUMERIC(8,2) NOT NULL,
    work_summary TEXT NOT NULL,
    approval_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    approved_by_employee_id BIGINT,
    approved_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT time_entries_project_member_fk
        FOREIGN KEY (project_member_id)
        REFERENCES enterprise_core.project_members(project_member_id)
        ON DELETE CASCADE,
    CONSTRAINT time_entries_approved_by_fk
        FOREIGN KEY (approved_by_employee_id)
        REFERENCES enterprise_core.employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT time_entries_member_work_date_uk
        UNIQUE (project_member_id, work_date),
    CONSTRAINT time_entries_hours_chk
        CHECK (
            hours_worked >= 0.00
            AND overtime_hours >= 0.00
            AND billable_hours >= 0.00
            AND billable_hours <= (hours_worked + overtime_hours)
            AND (hours_worked + overtime_hours) <= 24.00
        )
);

CREATE TABLE enterprise_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_domain VARCHAR(80) NOT NULL,
    event_name VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_id BIGINT NOT NULL,
    actor_employee_id BIGINT,
    actor_username VARCHAR(120) NOT NULL,
    event_message TEXT NOT NULL,
    source_ip VARCHAR(60),
    event_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_actor_employee_fk
        FOREIGN KEY (actor_employee_id)
        REFERENCES enterprise_core.employees(employee_id)
        ON DELETE RESTRICT
);

CREATE INDEX idx_regions_country_id ON enterprise_core.regions(country_id);
CREATE INDEX idx_offices_region_id ON enterprise_core.offices(region_id);
CREATE INDEX idx_departments_office_id ON enterprise_core.departments(office_id);
CREATE INDEX idx_employees_department_id ON enterprise_core.employees(department_id);
CREATE INDEX idx_projects_client_id ON enterprise_core.projects(client_id);
CREATE INDEX idx_project_members_project_id ON enterprise_core.project_members(project_id);
CREATE INDEX idx_project_members_employee_id ON enterprise_core.project_members(employee_id);
CREATE INDEX idx_contracts_project_id ON enterprise_core.contracts(project_id);
CREATE INDEX idx_contract_items_contract_id ON enterprise_core.contract_items(contract_id);
CREATE INDEX idx_time_entries_project_member_id ON enterprise_core.time_entries(project_member_id);
CREATE INDEX idx_audit_events_entity_lookup ON enterprise_core.audit_events(entity_name, entity_id);

INSERT INTO enterprise_core.reference_currency (
    currency_code,
    currency_name,
    symbol,
    decimal_precision,
    is_active
) VALUES
    ('USD', 'United States Dollar', '$', 2, TRUE),
    ('EUR', 'Euro', '€', 2, TRUE),
    ('GBP', 'Pound Sterling', '£', 2, TRUE),
    ('JPY', 'Japanese Yen', '¥', 0, TRUE);

INSERT INTO enterprise_core.countries (
    iso_code,
    iso_code_three,
    country_name,
    phone_prefix,
    default_currency_id,
    is_operational
)
SELECT
    seed.iso_code,
    seed.iso_code_three,
    seed.country_name,
    seed.phone_prefix,
    c.currency_id,
    seed.is_operational
FROM (
    VALUES
        ('US', 'USA', 'United States of America', '+1', 'USD', TRUE),
        ('DE', 'DEU', 'Federal Republic of Germany', '+49', 'EUR', TRUE),
        ('GB', 'GBR', 'United Kingdom of Great Britain and Northern Ireland', '+44', 'GBP', TRUE),
        ('JP', 'JPN', 'Japan', '+81', 'JPY', TRUE)
) AS seed(iso_code, iso_code_three, country_name, phone_prefix, currency_code, is_operational)
JOIN enterprise_core.reference_currency c
    ON c.currency_code = seed.currency_code;

INSERT INTO enterprise_core.audit_events (
    event_domain,
    event_name,
    entity_name,
    entity_id,
    actor_employee_id,
    actor_username,
    event_message,
    source_ip
) VALUES
    (
        'MIGRATION',
        'SCHEMA_INITIALIZED',
        'SCHEMA',
        1,
        NULL,
        'system_migration',
        'Enterprise core schema initialized with foundational entities, relational integrity constraints, and baseline access control configuration.',
        '127.0.0.1'
    );

REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_core FROM PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA enterprise_core TO enterprise_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA enterprise_core TO enterprise_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_core TO enterprise_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_core TO enterprise_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_core TO enterprise_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA enterprise_core TO enterprise_reader;