DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_status_history;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product_price;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS category;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS address;
DROP TABLE IF EXISTS sales_order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS app_setting;

DROP ROLE IF EXISTS app_api;
DROP ROLE IF EXISTS app_analyst;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader
    NOLOGIN;

CREATE ROLE app_analyst
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_api
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_reader TO app_api;
GRANT app_reader TO app_analyst;

CREATE TABLE app_setting (
    setting_key text PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_setting_key_nonempty CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT app_setting_value_nonempty CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE address (
    address_id bigint PRIMARY KEY,
    address_line_1 text NOT NULL,
    address_line_2 text,
    city text NOT NULL,
    region text,
    postal_code text NOT NULL,
    country_code character(2) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_line_1_nonempty CHECK (length(btrim(address_line_1)) > 0),
    CONSTRAINT address_city_nonempty CHECK (length(btrim(city)) > 0),
    CONSTRAINT address_postal_code_nonempty CHECK (length(btrim(postal_code)) > 0),
    CONSTRAINT address_country_code_uppercase CHECK (country_code = upper(country_code)),
    CONSTRAINT address_country_code_length CHECK (length(country_code) = 2),
    CONSTRAINT address_latitude_range CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
    CONSTRAINT address_longitude_range CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180)
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    external_reference text NOT NULL UNIQUE,
    first_name text NOT NULL,
    last_name text NOT NULL,
    email text NOT NULL UNIQUE,
    phone_number text,
    date_of_birth date,
    status text NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_reference_nonempty CHECK (length(btrim(external_reference)) > 0),
    CONSTRAINT customer_first_name_nonempty CHECK (length(btrim(first_name)) > 0),
    CONSTRAINT customer_last_name_nonempty CHECK (length(btrim(last_name)) > 0),
    CONSTRAINT customer_email_lowercase CHECK (email = lower(email)),
    CONSTRAINT customer_email_nonempty CHECK (position('@' IN email) > 1),
    CONSTRAINT customer_status_valid CHECK (status IN ('active', 'inactive', 'suspended', 'prospect'))
);

CREATE TABLE customer_address (
    customer_id bigint NOT NULL,
    address_id bigint NOT NULL,
    address_type text NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    PRIMARY KEY (customer_id, address_id, address_type),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (address_id) REFERENCES address(address_id),
    CONSTRAINT customer_address_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_dates_valid CHECK (valid_until IS NULL OR valid_until >= valid_from)
);

CREATE TABLE category (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_name text NOT NULL UNIQUE,
    category_slug text NOT NULL UNIQUE,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_category_id) REFERENCES category(category_id),
    CONSTRAINT category_name_nonempty CHECK (length(btrim(category_name)) > 0),
    CONSTRAINT category_slug_lowercase CHECK (category_slug = lower(category_slug)),
    CONSTRAINT category_slug_nonempty CHECK (length(btrim(category_slug)) > 0)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    product_description text,
    unit_of_measure text NOT NULL DEFAULT 'each',
    is_active boolean NOT NULL DEFAULT true,
    taxable boolean NOT NULL DEFAULT true,
    weight_grams numeric(12,3),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES category(category_id),
    CONSTRAINT product_sku_nonempty CHECK (length(btrim(sku)) > 0),
    CONSTRAINT product_name_nonempty CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_unit_valid CHECK (unit_of_measure IN ('each', 'kilogram', 'gram', 'liter', 'meter')),
    CONSTRAINT product_weight_nonnegative CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE product_tag (
    product_id bigint NOT NULL,
    tag_name text NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_name),
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT product_tag_name_nonempty CHECK (length(btrim(tag_name)) > 0)
);

CREATE TABLE product_price (
    product_price_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    currency_code character(3) NOT NULL,
    price numeric(14,2) NOT NULL,
    effective_from timestamp with time zone NOT NULL,
    effective_until timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT product_price_currency_uppercase CHECK (currency_code = upper(currency_code)),
    CONSTRAINT product_price_currency_length CHECK (length(currency_code) = 3),
    CONSTRAINT product_price_nonnegative CHECK (price >= 0),
    CONSTRAINT product_price_period_valid CHECK (effective_until IS NULL OR effective_until > effective_from),
    UNIQUE (product_id, currency_code, effective_from)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code text NOT NULL UNIQUE,
    warehouse_name text NOT NULL,
    address_id bigint NOT NULL,
    manager_name text,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (address_id) REFERENCES address(address_id),
    CONSTRAINT warehouse_code_nonempty CHECK (length(btrim(warehouse_code)) > 0),
    CONSTRAINT warehouse_name_nonempty CHECK (length(btrim(warehouse_name)) > 0)
);

CREATE TABLE warehouse_stock (
    warehouse_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity_on_hand numeric(16,3) NOT NULL DEFAULT 0,
    quantity_reserved numeric(16,3) NOT NULL DEFAULT 0,
    reorder_level numeric(16,3) NOT NULL DEFAULT 0,
    last_counted_at timestamp with time zone,
    PRIMARY KEY (warehouse_id, product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT warehouse_stock_on_hand_nonnegative CHECK (quantity_on_hand >= 0),
    CONSTRAINT warehouse_stock_reserved_nonnegative CHECK (quantity_reserved >= 0),
    CONSTRAINT warehouse_stock_reorder_nonnegative CHECK (reorder_level >= 0),
    CONSTRAINT warehouse_stock_reserved_within_stock CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE sales_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_number text NOT NULL UNIQUE,
    order_status text NOT NULL DEFAULT 'pending',
    currency_code character(3) NOT NULL,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_total numeric(14,2) NOT NULL DEFAULT 0,
    shipping_total numeric(14,2) NOT NULL DEFAULT 0,
    discount_total numeric(14,2) NOT NULL DEFAULT 0,
    grand_total numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (billing_address_id) REFERENCES address(address_id),
    FOREIGN KEY (shipping_address_id) REFERENCES address(address_id),
    CONSTRAINT sales_order_number_nonempty CHECK (length(btrim(order_number)) > 0),
    CONSTRAINT sales_order_status_valid CHECK (order_status IN ('pending', 'confirmed', 'packed', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT sales_order_currency_uppercase CHECK (currency_code = upper(currency_code)),
    CONSTRAINT sales_order_currency_length CHECK (length(currency_code) = 3),
    CONSTRAINT sales_order_subtotal_nonnegative CHECK (subtotal >= 0),
    CONSTRAINT sales_order_tax_nonnegative CHECK (tax_total >= 0),
    CONSTRAINT sales_order_shipping_nonnegative CHECK (shipping_total >= 0),
    CONSTRAINT sales_order_discount_nonnegative CHECK (discount_total >= 0),
    CONSTRAINT sales_order_total_nonnegative CHECK (grand_total >= 0),
    CONSTRAINT sales_order_total_reconciles CHECK (grand_total = subtotal + tax_total + shipping_total - discount_total)
);

CREATE TABLE sales_order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(16,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES sales_order(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT sales_order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT sales_order_item_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT sales_order_item_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT sales_order_item_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT sales_order_item_total_reconciles CHECK (line_total = quantity * unit_price - discount_amount + tax_amount)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    order_id bigint NOT NULL UNIQUE,
    invoice_number text NOT NULL UNIQUE,
    invoice_status text NOT NULL DEFAULT 'issued',
    issued_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at timestamp with time zone NOT NULL,
    paid_at timestamp with time zone,
    amount_due numeric(14,2) NOT NULL,
    amount_paid numeric(14,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (order_id) REFERENCES sales_order(order_id),
    CONSTRAINT invoice_number_nonempty CHECK (length(btrim(invoice_number)) > 0),
    CONSTRAINT invoice_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_due_after_issue CHECK (due_at >= issued_at),
    CONSTRAINT invoice_amount_due_nonnegative CHECK (amount_due >= 0),
    CONSTRAINT invoice_amount_paid_nonnegative CHECK (amount_paid >= 0),
    CONSTRAINT invoice_amount_paid_not_excessive CHECK (amount_paid <= amount_due)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    description text NOT NULL,
    quantity numeric(16,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_total numeric(14,2) NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT invoice_line_description_nonempty CHECK (length(btrim(description)) > 0),
    CONSTRAINT invoice_line_quantity_positive CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_total_reconciles CHECK (line_total = quantity * unit_price)
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    transaction_reference text NOT NULL UNIQUE,
    payment_method text NOT NULL,
    payment_status text NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code character(3) NOT NULL,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    CONSTRAINT payment_reference_nonempty CHECK (length(btrim(transaction_reference)) > 0),
    CONSTRAINT payment_method_valid CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit')),
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_positive CHECK (amount > 0),
    CONSTRAINT payment_currency_uppercase CHECK (currency_code = upper(currency_code)),
    CONSTRAINT payment_currency_length CHECK (length(currency_code) = 3)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number text UNIQUE,
    carrier_name text,
    shipment_status text NOT NULL DEFAULT 'created',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES sales_order(order_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id),
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('created', 'packed', 'shipped', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_delivery_after_shipping CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity numeric(16,3) NOT NULL,
    PRIMARY KEY (shipment_id, order_item_id),
    FOREIGN KEY (shipment_id) REFERENCES shipment(shipment_id),
    FOREIGN KEY (order_item_id) REFERENCES sales_order_item(order_item_id),
    CONSTRAINT shipment_item_quantity_positive CHECK (quantity > 0)
);

CREATE TABLE shipment_status_history (
    shipment_status_history_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    previous_status text,
    current_status text NOT NULL,
    changed_by text NOT NULL,
    changed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note text,
    FOREIGN KEY (shipment_id) REFERENCES shipment(shipment_id),
    CONSTRAINT shipment_history_current_status_valid CHECK (current_status IN ('created', 'packed', 'shipped', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_history_actor_nonempty CHECK (length(btrim(changed_by)) > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    event_time timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name text NOT NULL,
    event_type text NOT NULL,
    entity_name text NOT NULL,
    entity_id text,
    event_description text NOT NULL,
    source_ip text,
    metadata text,
    CONSTRAINT audit_actor_nonempty CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_type_nonempty CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_entity_name_nonempty CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_description_nonempty CHECK (length(btrim(event_description)) > 0)
);

CREATE INDEX customer_status_idx
    ON customer (status);

CREATE INDEX customer_created_at_idx
    ON customer (created_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id);

CREATE INDEX category_parent_idx
    ON category (parent_category_id);

CREATE INDEX product_category_active_idx
    ON product (category_id, is_active);

CREATE INDEX product_tag_tag_name_idx
    ON product_tag (tag_name);

CREATE INDEX product_price_lookup_idx
    ON product_price (product_id, currency_code, effective_from);

CREATE INDEX warehouse_stock_product_idx
    ON warehouse_stock (product_id);

CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status);

CREATE INDEX sales_order_created_at_idx
    ON sales_order (created_at);

CREATE INDEX sales_order_item_product_idx
    ON sales_order_item (product_id);

CREATE INDEX invoice_status_due_idx
    ON invoice (invoice_status, due_at);

CREATE INDEX payment_invoice_status_idx
    ON payment_transaction (invoice_id, payment_status);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_history_shipment_time_idx
    ON shipment_status_history (shipment_id, changed_at);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_id);

CREATE INDEX audit_event_time_idx
    ON audit_event (event_time);

REVOKE ALL ON TABLE app_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE address FROM PUBLIC;
REVOKE ALL ON TABLE category FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE product_tag FROM PUBLIC;
REVOKE ALL ON TABLE product_price FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE warehouse_stock FROM PUBLIC;
REVOKE ALL ON TABLE sales_order FROM PUBLIC;
REVOKE ALL ON TABLE sales_order_item FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE shipment_status_history FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT SELECT ON TABLE customer TO app_reader;
GRANT SELECT ON TABLE customer_address TO app_reader;
GRANT SELECT ON TABLE address TO app_reader;
GRANT SELECT ON TABLE category TO app_reader;
GRANT SELECT ON TABLE product TO app_reader;
GRANT SELECT ON TABLE product_tag TO app_reader;
GRANT SELECT ON TABLE product_price TO app_reader;
GRANT SELECT ON TABLE warehouse TO app_reader;
GRANT SELECT ON TABLE warehouse_stock TO app_reader;
GRANT SELECT ON TABLE sales_order TO app_reader;
GRANT SELECT ON TABLE sales_order_item TO app_reader;
GRANT SELECT ON TABLE invoice TO app_reader;
GRANT SELECT ON TABLE invoice_line TO app_reader;
GRANT SELECT ON TABLE payment_transaction TO app_reader;
GRANT SELECT ON TABLE shipment TO app_reader;
GRANT SELECT ON TABLE shipment_item TO app_reader;
GRANT SELECT ON TABLE shipment_status_history TO app_reader;

GRANT USAGE ON SCHEMA public TO app_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_analyst;
GRANT INSERT ON TABLE audit_event TO app_analyst;

GRANT USAGE ON SCHEMA public TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE customer TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE address TO app_api;
GRANT SELECT ON TABLE category TO app_api;
GRANT SELECT ON TABLE product TO app_api;
GRANT SELECT ON TABLE product_tag TO app_api;
GRANT SELECT ON TABLE product_price TO app_api;
GRANT SELECT ON TABLE warehouse TO app_api;
GRANT SELECT ON TABLE warehouse_stock TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE sales_order TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE sales_order_item TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_line TO app_api;
GRANT SELECT, INSERT ON TABLE payment_transaction TO app_api;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment TO app_api;
GRANT SELECT, INSERT ON TABLE shipment_item TO app_api;
GRANT SELECT, INSERT ON TABLE shipment_status_history TO app_api;
GRANT INSERT ON TABLE audit_event TO app_api;

REVOKE UPDATE, DELETE, TRUNCATE ON TABLE audit_event FROM app_analyst;
REVOKE DELETE, TRUNCATE ON TABLE customer FROM app_api;
REVOKE DELETE, TRUNCATE ON TABLE sales_order FROM app_api;
REVOKE DELETE, TRUNCATE ON TABLE invoice FROM app_api;
REVOKE DELETE, TRUNCATE ON TABLE shipment FROM app_api;