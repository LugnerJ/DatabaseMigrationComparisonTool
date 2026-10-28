DROP TABLE IF EXISTS public.order_audit;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.suppliers;
DROP TABLE IF EXISTS public.departments;

DROP SEQUENCE IF EXISTS public.order_audit_audit_id_seq;
DROP SEQUENCE IF EXISTS public.order_items_order_item_id_seq;
DROP SEQUENCE IF EXISTS public.orders_order_id_seq;
DROP SEQUENCE IF EXISTS public.products_product_id_seq;
DROP SEQUENCE IF EXISTS public.customer_addresses_address_id_seq;
DROP SEQUENCE IF EXISTS public.customers_customer_id_seq;
DROP SEQUENCE IF EXISTS public.suppliers_supplier_id_seq;
DROP SEQUENCE IF EXISTS public.departments_department_id_seq;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_readonly
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER application_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE SEQUENCE public.departments_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.suppliers_supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.customers_customer_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.customer_addresses_address_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.products_product_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.orders_order_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.order_items_order_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE SEQUENCE public.order_audit_audit_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 1;

CREATE TABLE public.departments (
    department_id integer NOT NULL DEFAULT nextval('public.departments_department_id_seq'::regclass),
    department_code varchar(30) NOT NULL,
    department_name varchar(150) NOT NULL,
    description text,
    manager_name varchar(200),
    budget_amount numeric(15,2) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT departments_pkey PRIMARY KEY (department_id),
    CONSTRAINT departments_code_key UNIQUE (department_code),
    CONSTRAINT departments_name_key UNIQUE (department_name)
);

CREATE TABLE public.suppliers (
    supplier_id integer NOT NULL DEFAULT nextval('public.suppliers_supplier_id_seq'::regclass),
    supplier_code varchar(40) NOT NULL,
    legal_name varchar(200) NOT NULL,
    contact_name varchar(200),
    contact_email varchar(320),
    contact_phone varchar(40),
    tax_identifier varchar(80),
    payment_terms_days integer NOT NULL DEFAULT 30,
    is_preferred boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT suppliers_pkey PRIMARY KEY (supplier_id),
    CONSTRAINT suppliers_code_key UNIQUE (supplier_code),
    CONSTRAINT suppliers_tax_identifier_key UNIQUE (tax_identifier)
);

CREATE TABLE public.customers (
    customer_id bigint NOT NULL DEFAULT nextval('public.customers_customer_id_seq'::regclass),
    customer_number varchar(50) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320),
    phone varchar(40),
    date_of_birth date,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(15,2) NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_contacted_at timestamptz,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_number_key UNIQUE (customer_number),
    CONSTRAINT customers_email_key UNIQUE (email)
);

CREATE TABLE public.customer_addresses (
    address_id bigint NOT NULL DEFAULT nextval('public.customer_addresses_address_id_seq'::regclass),
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL DEFAULT 'shipping',
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL DEFAULT 'US',
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
);

CREATE TABLE public.products (
    product_id bigint NOT NULL DEFAULT nextval('public.products_product_id_seq'::regclass),
    product_sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    department_id integer NOT NULL,
    supplier_id integer,
    unit_price numeric(15,2) NOT NULL DEFAULT 0,
    unit_cost numeric(15,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    is_taxable boolean NOT NULL DEFAULT true,
    is_discontinued boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (product_sku),
    CONSTRAINT products_department_fk
        FOREIGN KEY (department_id)
        REFERENCES public.departments (department_id),
    CONSTRAINT products_supplier_fk
        FOREIGN KEY (supplier_id)
        REFERENCES public.suppliers (supplier_id)
);

CREATE TABLE public.orders (
    order_id bigint NOT NULL DEFAULT nextval('public.orders_order_id_seq'::regclass),
    order_number varchar(60) NOT NULL,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(15,2) NOT NULL DEFAULT 0,
    discount_amount numeric(15,2) NOT NULL DEFAULT 0,
    tax_amount numeric(15,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(15,2) NOT NULL DEFAULT 0,
    total_amount numeric(15,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.customer_addresses (address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.customer_addresses (address_id)
);

CREATE TABLE public.order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('public.order_items_order_item_id_seq'::regclass),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_sequence integer NOT NULL,
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(15,2) NOT NULL DEFAULT 0,
    discount_amount numeric(15,2) NOT NULL DEFAULT 0,
    tax_amount numeric(15,2) NOT NULL DEFAULT 0,
    line_total numeric(15,2) NOT NULL DEFAULT 0,
    item_description varchar(300),
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_sequence_key UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
);

CREATE TABLE public.order_audit (
    audit_id bigint NOT NULL DEFAULT nextval('public.order_audit_audit_id_seq'::regclass),
    order_id bigint NOT NULL,
    event_type varchar(60) NOT NULL,
    previous_status varchar(30),
    new_status varchar(30),
    event_message text,
    changed_by varchar(150) NOT NULL,
    changed_at timestamptz NOT NULL DEFAULT now(),
    client_ip_address varchar(80),
    request_identifier varchar(120),
    CONSTRAINT order_audit_pkey PRIMARY KEY (audit_id),
    CONSTRAINT order_audit_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
);

ALTER SEQUENCE public.departments_department_id_seq
    OWNED BY public.departments.department_id;

ALTER SEQUENCE public.suppliers_supplier_id_seq
    OWNED BY public.suppliers.supplier_id;

ALTER SEQUENCE public.customers_customer_id_seq
    OWNED BY public.customers.customer_id;

ALTER SEQUENCE public.customer_addresses_address_id_seq
    OWNED BY public.customer_addresses.address_id;

ALTER SEQUENCE public.products_product_id_seq
    OWNED BY public.products.product_id;

ALTER SEQUENCE public.orders_order_id_seq
    OWNED BY public.orders.order_id;

ALTER SEQUENCE public.order_items_order_item_id_seq
    OWNED BY public.order_items.order_item_id;

ALTER SEQUENCE public.order_audit_audit_id_seq
    OWNED BY public.order_audit.audit_id;

CREATE INDEX customers_name_idx
    ON public.customers (last_name, first_name);

CREATE INDEX customer_addresses_customer_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX products_department_idx
    ON public.products (department_id, is_discontinued);

CREATE INDEX products_supplier_idx
    ON public.products (supplier_id);

CREATE INDEX orders_customer_status_idx
    ON public.orders (customer_id, order_status, created_at);

CREATE INDEX orders_placed_at_idx
    ON public.orders (placed_at);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id, order_id);

CREATE INDEX order_audit_order_time_idx
    ON public.order_audit (order_id, changed_at);

REVOKE ALL PRIVILEGES ON TABLE
    public.departments,
    public.suppliers,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.order_audit
FROM PUBLIC;

REVOKE ALL PRIVILEGES ON SEQUENCE
    public.departments_department_id_seq,
    public.suppliers_supplier_id_seq,
    public.customers_customer_id_seq,
    public.customer_addresses_address_id_seq,
    public.products_product_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.order_audit_audit_id_seq
FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE
    public.departments,
    public.suppliers,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.order_audit
TO app_owner;

GRANT ALL PRIVILEGES ON SEQUENCE
    public.departments_department_id_seq,
    public.suppliers_supplier_id_seq,
    public.customers_customer_id_seq,
    public.customer_addresses_address_id_seq,
    public.products_product_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.order_audit_audit_id_seq
TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customers,
    public.customer_addresses,
    public.orders,
    public.order_items
TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.departments,
    public.suppliers,
    public.products
TO app_writer;

GRANT SELECT ON TABLE
    public.order_audit
TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE
    public.departments_department_id_seq,
    public.suppliers_supplier_id_seq,
    public.customers_customer_id_seq,
    public.customer_addresses_address_id_seq,
    public.products_product_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq
TO app_writer;

GRANT SELECT ON TABLE
    public.departments,
    public.suppliers,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.order_audit
TO app_readonly;

GRANT app_writer TO application_user;
GRANT app_readonly TO reporting_user;

GRANT SELECT ON TABLE
    public.order_audit
TO reporting_user;

GRANT SELECT ON TABLE
    public.orders,
    public.order_items,
    public.customers,
    public.products
TO reporting_user;