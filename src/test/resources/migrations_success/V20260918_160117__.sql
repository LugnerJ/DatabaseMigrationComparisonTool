DROP ROLE IF EXISTS "platform_readonly";
DROP ROLE IF EXISTS "platform_operator";
DROP ROLE IF EXISTS "platform_auditor";

DROP INDEX IF EXISTS "idx_audit_events_created_at";
DROP INDEX IF EXISTS "idx_audit_events_actor_id";
DROP INDEX IF EXISTS "idx_order_items_product_id";
DROP INDEX IF EXISTS "idx_order_items_order_id";
DROP INDEX IF EXISTS "idx_orders_customer_id";
DROP INDEX IF EXISTS "idx_orders_status_created_at";
DROP INDEX IF EXISTS "idx_products_category_id";
DROP INDEX IF EXISTS "idx_customers_email";

DROP TABLE IF EXISTS "audit_events";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "customers";

CREATE ROLE "platform_readonly"
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE "platform_operator"
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE "platform_auditor"
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "customers" (
    "customer_id" bigint NOT NULL,
    "external_reference" varchar(120) NOT NULL,
    "email_address" varchar(320) NOT NULL,
    "display_name" varchar(200) NOT NULL,
    "phone_number" varchar(40),
    "status" varchar(30) NOT NULL DEFAULT 'active',
    "marketing_opt_in" boolean NOT NULL DEFAULT false,
    "created_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "customers_pk"
        PRIMARY KEY ("customer_id"),
    CONSTRAINT "customers_external_reference_uq"
        UNIQUE ("external_reference"),
    CONSTRAINT "customers_email_address_uq"
        UNIQUE ("email_address"),
    CONSTRAINT "customers_status_ck"
        CHECK ("status" IN ('active', 'inactive', 'suspended')),
    CONSTRAINT "customers_email_format_ck"
        CHECK (position('@' IN "email_address") > 1)
);

CREATE TABLE "categories" (
    "category_id" bigint NOT NULL,
    "category_code" varchar(60) NOT NULL,
    "category_name" varchar(160) NOT NULL,
    "description" text,
    "is_enabled" boolean NOT NULL DEFAULT true,
    "created_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "categories_pk"
        PRIMARY KEY ("category_id"),
    CONSTRAINT "categories_category_code_uq"
        UNIQUE ("category_code"),
    CONSTRAINT "categories_category_name_uq"
        UNIQUE ("category_name"),
    CONSTRAINT "categories_category_code_ck"
        CHECK (length(trim("category_code")) >= 2),
    CONSTRAINT "categories_category_name_ck"
        CHECK (length(trim("category_name")) >= 2)
);

CREATE TABLE "products" (
    "product_id" bigint NOT NULL,
    "category_id" bigint NOT NULL,
    "sku" varchar(80) NOT NULL,
    "product_name" varchar(240) NOT NULL,
    "product_description" text,
    "unit_price" numeric(18, 4) NOT NULL,
    "currency_code" varchar(3) NOT NULL DEFAULT 'USD',
    "inventory_quantity" integer NOT NULL DEFAULT 0,
    "is_active" boolean NOT NULL DEFAULT true,
    "created_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "products_pk"
        PRIMARY KEY ("product_id"),
    CONSTRAINT "products_category_fk"
        FOREIGN KEY ("category_id")
        REFERENCES "categories" ("category_id"),
    CONSTRAINT "products_sku_uq"
        UNIQUE ("sku"),
    CONSTRAINT "products_unit_price_ck"
        CHECK ("unit_price" >= 0),
    CONSTRAINT "products_inventory_quantity_ck"
        CHECK ("inventory_quantity" >= 0),
    CONSTRAINT "products_currency_code_ck"
        CHECK ("currency_code" ~ '^[A-Z]{3}$'),
    CONSTRAINT "products_name_ck"
        CHECK (length(trim("product_name")) >= 2)
);

CREATE TABLE "orders" (
    "order_id" bigint NOT NULL,
    "customer_id" bigint NOT NULL,
    "order_number" varchar(80) NOT NULL,
    "status" varchar(30) NOT NULL DEFAULT 'pending',
    "subtotal_amount" numeric(18, 4) NOT NULL DEFAULT 0,
    "tax_amount" numeric(18, 4) NOT NULL DEFAULT 0,
    "shipping_amount" numeric(18, 4) NOT NULL DEFAULT 0,
    "total_amount" numeric(18, 4) NOT NULL DEFAULT 0,
    "currency_code" varchar(3) NOT NULL DEFAULT 'USD',
    "placed_at" timestamptz,
    "fulfilled_at" timestamptz,
    "created_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "orders_pk"
        PRIMARY KEY ("order_id"),
    CONSTRAINT "orders_customer_fk"
        FOREIGN KEY ("customer_id")
        REFERENCES "customers" ("customer_id"),
    CONSTRAINT "orders_order_number_uq"
        UNIQUE ("order_number"),
    CONSTRAINT "orders_status_ck"
        CHECK ("status" IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT "orders_subtotal_amount_ck"
        CHECK ("subtotal_amount" >= 0),
    CONSTRAINT "orders_tax_amount_ck"
        CHECK ("tax_amount" >= 0),
    CONSTRAINT "orders_shipping_amount_ck"
        CHECK ("shipping_amount" >= 0),
    CONSTRAINT "orders_total_amount_ck"
        CHECK ("total_amount" = "subtotal_amount" + "tax_amount" + "shipping_amount"),
    CONSTRAINT "orders_currency_code_ck"
        CHECK ("currency_code" ~ '^[A-Z]{3}$'),
    CONSTRAINT "orders_fulfillment_order_ck"
        CHECK ("fulfilled_at" IS NULL OR "placed_at" IS NOT NULL)
);

CREATE TABLE "order_items" (
    "order_item_id" bigint NOT NULL,
    "order_id" bigint NOT NULL,
    "product_id" bigint NOT NULL,
    "quantity" integer NOT NULL,
    "unit_price" numeric(18, 4) NOT NULL,
    "discount_amount" numeric(18, 4) NOT NULL DEFAULT 0,
    "line_total" numeric(18, 4) NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "order_items_pk"
        PRIMARY KEY ("order_item_id"),
    CONSTRAINT "order_items_order_fk"
        FOREIGN KEY ("order_id")
        REFERENCES "orders" ("order_id"),
    CONSTRAINT "order_items_product_fk"
        FOREIGN KEY ("product_id")
        REFERENCES "products" ("product_id"),
    CONSTRAINT "order_items_quantity_ck"
        CHECK ("quantity" > 0),
    CONSTRAINT "order_items_unit_price_ck"
        CHECK ("unit_price" >= 0),
    CONSTRAINT "order_items_discount_amount_ck"
        CHECK ("discount_amount" >= 0),
    CONSTRAINT "order_items_line_total_ck"
        CHECK ("line_total" = ("quantity" * "unit_price") - "discount_amount"),
    CONSTRAINT "order_items_discount_limit_ck"
        CHECK ("discount_amount" <= ("quantity" * "unit_price"))
);

CREATE TABLE "audit_events" (
    "audit_event_id" bigint NOT NULL,
    "actor_id" bigint,
    "event_type" varchar(100) NOT NULL,
    "entity_type" varchar(100) NOT NULL,
    "entity_id" varchar(120) NOT NULL,
    "event_payload" text,
    "source_ip_address" varchar(64),
    "created_at" timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "audit_events_pk"
        PRIMARY KEY ("audit_event_id"),
    CONSTRAINT "audit_events_actor_fk"
        FOREIGN KEY ("actor_id")
        REFERENCES "customers" ("customer_id"),
    CONSTRAINT "audit_events_event_type_ck"
        CHECK (length(trim("event_type")) >= 2),
    CONSTRAINT "audit_events_entity_type_ck"
        CHECK (length(trim("entity_type")) >= 2),
    CONSTRAINT "audit_events_entity_id_ck"
        CHECK (length(trim("entity_id")) >= 1),
    CONSTRAINT "audit_events_source_ip_ck"
        CHECK ("source_ip_address" IS NULL OR length(trim("source_ip_address")) >= 7)
);

CREATE INDEX "idx_customers_email"
    ON "customers" ("email_address");

CREATE INDEX "idx_products_category_id"
    ON "products" ("category_id");

CREATE INDEX "idx_orders_customer_id"
    ON "orders" ("customer_id");

CREATE INDEX "idx_orders_status_created_at"
    ON "orders" ("status", "created_at" DESC);

CREATE INDEX "idx_order_items_order_id"
    ON "order_items" ("order_id");

CREATE INDEX "idx_order_items_product_id"
    ON "order_items" ("product_id");

CREATE INDEX "idx_audit_events_actor_id"
    ON "audit_events" ("actor_id");

CREATE INDEX "idx_audit_events_created_at"
    ON "audit_events" ("created_at" DESC);

REVOKE ALL ON TABLE "customers" FROM PUBLIC;
REVOKE ALL ON TABLE "categories" FROM PUBLIC;
REVOKE ALL ON TABLE "products" FROM PUBLIC;
REVOKE ALL ON TABLE "orders" FROM PUBLIC;
REVOKE ALL ON TABLE "order_items" FROM PUBLIC;
REVOKE ALL ON TABLE "audit_events" FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO "platform_readonly";
GRANT USAGE ON SCHEMA public TO "platform_operator";
GRANT USAGE ON SCHEMA public TO "platform_auditor";

GRANT SELECT ON TABLE "customers" TO "platform_readonly";
GRANT SELECT ON TABLE "categories" TO "platform_readonly";
GRANT SELECT ON TABLE "products" TO "platform_readonly";
GRANT SELECT ON TABLE "orders" TO "platform_readonly";
GRANT SELECT ON TABLE "order_items" TO "platform_readonly";
GRANT SELECT ON TABLE "audit_events" TO "platform_readonly";

GRANT SELECT, INSERT, UPDATE ON TABLE "customers" TO "platform_operator";
GRANT SELECT, INSERT, UPDATE ON TABLE "categories" TO "platform_operator";
GRANT SELECT, INSERT, UPDATE ON TABLE "products" TO "platform_operator";
GRANT SELECT, INSERT, UPDATE ON TABLE "orders" TO "platform_operator";
GRANT SELECT, INSERT, UPDATE ON TABLE "order_items" TO "platform_operator";
GRANT SELECT, INSERT ON TABLE "audit_events" TO "platform_operator";

GRANT SELECT ON TABLE "customers" TO "platform_auditor";
GRANT SELECT ON TABLE "categories" TO "platform_auditor";
GRANT SELECT ON TABLE "products" TO "platform_auditor";
GRANT SELECT ON TABLE "orders" TO "platform_auditor";
GRANT SELECT ON TABLE "order_items" TO "platform_auditor";
GRANT SELECT ON TABLE "audit_events" TO "platform_auditor";

GRANT "platform_readonly" TO "platform_auditor";
GRANT "platform_readonly" TO "platform_operator";

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON TABLE "audit_events"
    FROM "platform_auditor";

REVOKE DELETE, TRUNCATE
    ON TABLE "customers"
    FROM "platform_operator";

REVOKE DELETE, TRUNCATE
    ON TABLE "categories"
    FROM "platform_operator";

REVOKE DELETE, TRUNCATE
    ON TABLE "products"
    FROM "platform_operator";

REVOKE DELETE, TRUNCATE
    ON TABLE "orders"
    FROM "platform_operator";

REVOKE DELETE, TRUNCATE
    ON TABLE "order_items"
    FROM "platform_operator";