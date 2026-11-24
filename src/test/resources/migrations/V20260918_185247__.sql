DROP VIEW IF EXISTS migration_lab_invoice_summary;
DROP VIEW IF EXISTS migration_lab_customer_value;
DROP VIEW IF EXISTS migration_lab_inventory_position;
DROP TABLE IF EXISTS migration_lab_payment_allocation;
DROP TABLE IF EXISTS migration_lab_invoice_line;
DROP TABLE IF EXISTS migration_lab_invoice;
DROP TABLE IF EXISTS migration_lab_payment;
DROP TABLE IF EXISTS migration_lab_inventory_movement;
DROP TABLE IF EXISTS migration_lab_product;
DROP TABLE IF EXISTS migration_lab_customer_address;
DROP TABLE IF EXISTS migration_lab_customer;
DROP TABLE IF EXISTS migration_lab_currency;
DROP ROLE IF EXISTS migration_lab_readonly;
DROP ROLE IF EXISTS migration_lab_operator;
DROP ROLE IF EXISTS migration_lab_reporting;
DROP ROLE IF EXISTS migration_lab_application;

CREATE ROLE migration_lab_application
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_lab_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_lab_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_lab_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_lab_currency (
    currency_code char(3) PRIMARY KEY,
    currency_name varchar(100) NOT NULL,
    decimal_places smallint NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_currency_decimal_places_valid
        CHECK (decimal_places BETWEEN 0 AND 6)
);

CREATE TABLE migration_lab_customer (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    tax_identifier varchar(80),
    preferred_currency_code char(3) NOT NULL,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_customer_currency_fk
        FOREIGN KEY (preferred_currency_code)
        REFERENCES migration_lab_currency(currency_code),
    CONSTRAINT migration_lab_customer_status_valid
        CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT migration_lab_customer_credit_limit_valid
        CHECK (credit_limit >= 0)
);

CREATE TABLE migration_lab_customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    CONSTRAINT migration_lab_customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab_customer(customer_id)
        ON DELETE CASCADE,
    CONSTRAINT migration_lab_customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT migration_lab_customer_address_dates_valid
        CHECK (valid_until IS NULL OR valid_until >= valid_from)
);

CREATE TABLE migration_lab_product (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_of_measure varchar(30) NOT NULL,
    standard_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    is_taxable boolean NOT NULL DEFAULT true,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_product_standard_price_valid
        CHECK (standard_price >= 0),
    CONSTRAINT migration_lab_product_cost_price_valid
        CHECK (cost_price >= 0),
    CONSTRAINT migration_lab_product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE migration_lab_inventory_movement (
    movement_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    movement_reference varchar(120) NOT NULL UNIQUE,
    movement_type varchar(30) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_cost numeric(18,4) NOT NULL DEFAULT 0,
    warehouse_code varchar(40) NOT NULL,
    movement_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_document varchar(120),
    notes text,
    CONSTRAINT migration_lab_inventory_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_lab_product(product_id),
    CONSTRAINT migration_lab_inventory_movement_type_valid
        CHECK (movement_type IN ('receipt', 'shipment', 'adjustment', 'return', 'transfer')),
    CONSTRAINT migration_lab_inventory_quantity_valid
        CHECK (quantity <> 0),
    CONSTRAINT migration_lab_inventory_unit_cost_valid
        CHECK (unit_cost >= 0)
);

CREATE TABLE migration_lab_invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    grand_total numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab_customer(customer_id),
    CONSTRAINT migration_lab_invoice_currency_fk
        FOREIGN KEY (currency_code)
        REFERENCES migration_lab_currency(currency_code),
    CONSTRAINT migration_lab_invoice_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT migration_lab_invoice_due_date_valid
        CHECK (due_date >= invoice_date),
    CONSTRAINT migration_lab_invoice_amounts_valid
        CHECK (
            subtotal >= 0
            AND tax_total >= 0
            AND discount_total >= 0
            AND grand_total >= 0
            AND amount_paid >= 0
        )
);

CREATE TABLE migration_lab_invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT migration_lab_invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_lab_invoice(invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT migration_lab_invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_lab_product(product_id),
    CONSTRAINT migration_lab_invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT migration_lab_invoice_line_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT migration_lab_invoice_line_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT migration_lab_invoice_line_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT migration_lab_invoice_line_tax_valid
        CHECK (tax_amount >= 0)
);

CREATE TABLE migration_lab_payment (
    payment_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'received',
    payment_date date NOT NULL DEFAULT CURRENT_DATE,
    currency_code char(3) NOT NULL,
    payment_amount numeric(18,2) NOT NULL,
    external_transaction_id varchar(160),
    payment_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_payment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab_customer(customer_id),
    CONSTRAINT migration_lab_payment_currency_fk
        FOREIGN KEY (currency_code)
        REFERENCES migration_lab_currency(currency_code),
    CONSTRAINT migration_lab_payment_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT migration_lab_payment_status_valid
        CHECK (payment_status IN ('pending', 'received', 'reversed', 'failed')),
    CONSTRAINT migration_lab_payment_amount_valid
        CHECK (payment_amount > 0)
);

CREATE TABLE migration_lab_payment_allocation (
    allocation_id bigint PRIMARY KEY,
    payment_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    allocated_amount numeric(18,2) NOT NULL,
    allocated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    allocation_notes text,
    CONSTRAINT migration_lab_payment_allocation_payment_fk
        FOREIGN KEY (payment_id)
        REFERENCES migration_lab_payment(payment_id)
        ON DELETE CASCADE,
    CONSTRAINT migration_lab_payment_allocation_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_lab_invoice(invoice_id),
    CONSTRAINT migration_lab_payment_invoice_unique
        UNIQUE (payment_id, invoice_id),
    CONSTRAINT migration_lab_payment_allocation_amount_valid
        CHECK (allocated_amount > 0)
);

CREATE INDEX migration_lab_customer_status_idx
    ON migration_lab_customer (customer_status, created_at);

CREATE INDEX migration_lab_customer_address_customer_idx
    ON migration_lab_customer_address (customer_id, address_type);

CREATE INDEX migration_lab_product_category_idx
    ON migration_lab_product (product_category, is_active);

CREATE INDEX migration_lab_inventory_product_time_idx
    ON migration_lab_inventory_movement (product_id, movement_timestamp);

CREATE INDEX migration_lab_invoice_customer_status_idx
    ON migration_lab_invoice (customer_id, invoice_status, due_date);

CREATE INDEX migration_lab_invoice_due_date_idx
    ON migration_lab_invoice (due_date, invoice_status);

CREATE INDEX migration_lab_invoice_line_product_idx
    ON migration_lab_invoice_line (product_id, invoice_id);

CREATE INDEX migration_lab_payment_customer_date_idx
    ON migration_lab_payment (customer_id, payment_date);

CREATE INDEX migration_lab_payment_allocation_invoice_idx
    ON migration_lab_payment_allocation (invoice_id, allocated_at);

CREATE VIEW migration_lab_customer_value AS
SELECT
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.customer_status,
    COUNT(DISTINCT i.invoice_id) AS invoice_count,
    COALESCE(SUM(i.grand_total), 0)::numeric(18,2) AS invoiced_value,
    COALESCE(SUM(i.amount_paid), 0)::numeric(18,2) AS collected_value,
    (
        COALESCE(SUM(i.grand_total), 0)
        - COALESCE(SUM(i.amount_paid), 0)
    )::numeric(18,2) AS outstanding_value,
    CASE
        WHEN COALESCE(SUM(i.grand_total), 0) = 0 THEN 0::numeric
        ELSE ROUND(
            COALESCE(SUM(i.amount_paid), 0)
            / NULLIF(SUM(i.grand_total), 0)
            * 100,
            2
        )
    END AS collection_percentage
FROM migration_lab_customer c
LEFT JOIN migration_lab_invoice i
    ON i.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.customer_status;

CREATE VIEW migration_lab_invoice_summary AS
SELECT
    i.invoice_id,
    i.invoice_number,
    i.customer_id,
    c.display_name AS customer_name,
    i.invoice_status,
    i.invoice_date,
    i.due_date,
    i.currency_code,
    COUNT(il.invoice_line_id) AS line_count,
    COALESCE(SUM(il.quantity), 0)::numeric(18,4) AS total_quantity,
    i.subtotal,
    i.tax_total,
    i.discount_total,
    i.grand_total,
    i.amount_paid,
    (i.grand_total - i.amount_paid)::numeric(18,2) AS balance_due,
    CASE
        WHEN i.invoice_status = 'void' THEN 'not_collectible'
        WHEN i.grand_total <= i.amount_paid THEN 'settled'
        WHEN CURRENT_DATE > i.due_date THEN 'overdue'
        WHEN i.amount_paid > 0 THEN 'partially_settled'
        ELSE 'open'
    END AS collection_state
FROM migration_lab_invoice i
JOIN migration_lab_customer c
    ON c.customer_id = i.customer_id
LEFT JOIN migration_lab_invoice_line il
    ON il.invoice_id = i.invoice_id
GROUP BY
    i.invoice_id,
    i.invoice_number,
    i.customer_id,
    c.display_name,
    i.invoice_status,
    i.invoice_date,
    i.due_date,
    i.currency_code,
    i.subtotal,
    i.tax_total,
    i.discount_total,
    i.grand_total,
    i.amount_paid;

CREATE VIEW migration_lab_inventory_position AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_category,
    p.unit_of_measure,
    COALESCE(SUM(
        CASE
            WHEN m.movement_type IN ('receipt', 'return') THEN m.quantity
            WHEN m.movement_type IN ('shipment', 'transfer') THEN -m.quantity
            ELSE m.quantity
        END
    ), 0)::numeric(18,4) AS available_quantity,
    COALESCE(SUM(
        CASE
            WHEN m.movement_type IN ('receipt', 'return') THEN m.quantity * m.unit_cost
            WHEN m.movement_type IN ('shipment', 'transfer') THEN -m.quantity * m.unit_cost
            ELSE m.quantity * m.unit_cost
        END
    ), 0)::numeric(18,2) AS inventory_value,
    MAX(m.movement_timestamp) AS last_movement_at
FROM migration_lab_product p
LEFT JOIN migration_lab_inventory_movement m
    ON m.product_id = p.product_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.product_category,
    p.unit_of_measure;

REVOKE ALL PRIVILEGES ON TABLE
    migration_lab_currency,
    migration_lab_customer,
    migration_lab_customer_address,
    migration_lab_product,
    migration_lab_inventory_movement,
    migration_lab_invoice,
    migration_lab_invoice_line,
    migration_lab_payment,
    migration_lab_payment_allocation
FROM PUBLIC;

REVOKE ALL PRIVILEGES ON TABLE
    migration_lab_customer_value,
    migration_lab_invoice_summary,
    migration_lab_inventory_position
FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON TABLE
    migration_lab_customer,
    migration_lab_customer_address,
    migration_lab_product,
    migration_lab_invoice,
    migration_lab_invoice_line,
    migration_lab_payment,
    migration_lab_payment_allocation
TO migration_lab_application;

GRANT SELECT ON TABLE
    migration_lab_currency,
    migration_lab_customer_value,
    migration_lab_invoice_summary,
    migration_lab_inventory_position
TO migration_lab_application;

GRANT SELECT ON TABLE
    migration_lab_currency,
    migration_lab_customer,
    migration_lab_customer_address,
    migration_lab_product,
    migration_lab_inventory_movement,
    migration_lab_invoice,
    migration_lab_invoice_line,
    migration_lab_payment,
    migration_lab_payment_allocation,
    migration_lab_customer_value,
    migration_lab_invoice_summary,
    migration_lab_inventory_position
TO migration_lab_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    migration_lab_customer,
    migration_lab_customer_address,
    migration_lab_product,
    migration_lab_inventory_movement,
    migration_lab_invoice,
    migration_lab_invoice_line,
    migration_lab_payment,
    migration_lab_payment_allocation
TO migration_lab_operator;

GRANT SELECT ON TABLE
    migration_lab_currency,
    migration_lab_customer_value,
    migration_lab_invoice_summary,
    migration_lab_inventory_position
TO migration_lab_operator;

GRANT SELECT ON TABLE
    migration_lab_currency,
    migration_lab_customer_value,
    migration_lab_invoice_summary,
    migration_lab_inventory_position
TO migration_lab_readonly;

GRANT migration_lab_readonly TO migration_lab_reporting;
GRANT migration_lab_reporting TO migration_lab_operator;
GRANT migration_lab_operator TO migration_lab_application;