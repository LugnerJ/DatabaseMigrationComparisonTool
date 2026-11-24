DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."customers";
DROP TABLE IF EXISTS "public"."audit_logs";
DROP TABLE IF EXISTS "public"."order_items";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "report_reader";

CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "report_reader" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "public"."customers" (
    "id" integer NOT NULL,
    "first_name" varchar(100),
    "last_name" varchar(100),
    "email" varchar(255),
    "created_at" timestamp,
    "active" boolean,
    "loyalty_score" integer,
    "preferences" text
);

CREATE TABLE "public"."products" (
    "id" integer NOT NULL,
    "sku" varchar(50),
    "name" varchar(200),
    "description" text,
    "price" numeric(12,2),
    "stock_quantity" integer,
    "is_active" boolean,
    "category" varchar(50)
);

CREATE TABLE "public"."orders" (
    "id" integer NOT NULL,
    "customer_id" integer,
    "order_date" timestamp,
    "status" varchar(20),
    "total_amount" numeric(12,2),
    "shipping_address" text,
    "billing_address" text,
    "is_gift" boolean
);

CREATE TABLE "public"."order_items" (
    "id" integer NOT NULL,
    "order_id" integer,
    "product_id" integer,
    "quantity" integer,
    "unit_price" numeric(12,2),
    "discount" numeric(5,2),
    "tax_rate" numeric(5,2)
);

CREATE TABLE "public"."audit_logs" (
    "id" integer NOT NULL,
    "table_name" varchar(50),
    "operation" varchar(10),
    "record_id" integer,
    "changed_by" varchar(50),
    "change_timestamp" timestamp,
    "details" text
);

ALTER TABLE "public"."customers" ADD PRIMARY KEY ("id");
ALTER TABLE "public"."products" ADD PRIMARY KEY ("id");
ALTER TABLE "public"."orders" ADD PRIMARY KEY ("id");
ALTER TABLE "public"."order_items" ADD PRIMARY KEY ("id");
ALTER TABLE "public"."audit_logs" ADD PRIMARY KEY ("id");

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."products" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."order_items" TO "app_service_user";
GRANT SELECT, INSERT ON TABLE "public"."audit_logs" TO "app_service_user";

GRANT SELECT ON TABLE "public"."customers" TO "report_reader";
GRANT SELECT ON TABLE "public"."products" TO "report_reader";
GRANT SELECT ON TABLE "public"."orders" TO "report_reader";
GRANT SELECT ON TABLE "public"."order_items" TO "report_reader";

ALTER TABLE "public"."customers" ADD COLUMN "middle_name" varchar(100);
ALTER TABLE "public"."customers" ADD COLUMN "phone_number" varchar(20);
ALTER TABLE "public"."customers" ADD COLUMN "last_login" timestamp;
ALTER TABLE "public"."customers" ADD COLUMN "account_locked" boolean;
ALTER TABLE "public"."customers" ADD COLUMN "tier_level" varchar(20);

ALTER TABLE "public"."products" ADD COLUMN "manufacturer" varchar(100);
ALTER TABLE "public"."products" ADD COLUMN "weight" numeric(10,2);
ALTER TABLE "public"."products" ADD COLUMN "dimensions" varchar(50);
ALTER TABLE "public"."products" ADD COLUMN "warranty_period" integer;
ALTER TABLE "public"."products" ADD COLUMN "storage_condition" varchar(100);

ALTER TABLE "public"."orders" ADD COLUMN "tracking_number" varchar(100);
ALTER TABLE "public"."orders" ADD COLUMN "payment_method" varchar(50);
ALTER TABLE "public"."orders" ADD COLUMN "currency" varchar(3);
ALTER TABLE "public"."orders" ADD COLUMN "promo_code" varchar(20);
ALTER TABLE "public"."orders" ADD COLUMN "estimated_delivery" date;

ALTER TABLE "public"."order_items" ADD COLUMN "return_reason" text;
ALTER TABLE "public"."order_items" ADD COLUMN "is_returned" boolean;
ALTER TABLE "public"."order_items" ADD COLUMN "warehouse_id" integer;
ALTER TABLE "public"."order_items" ADD COLUMN "batch_number" varchar(50);
ALTER TABLE "public"."order_items" ADD COLUMN "expiry_date" date;

ALTER TABLE "public"."audit_logs" ADD COLUMN "user_ip" varchar(45);
ALTER TABLE "public"."audit_logs" ADD COLUMN "session_id" varchar(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "previous_value" text;
ALTER TABLE "public"."audit_logs" ADD COLUMN "new_value" text;
ALTER TABLE "public"."audit_logs" ADD COLUMN "request_id" varchar(100);

ALTER TABLE "public"."customers" RENAME TO "users_master";
ALTER TABLE "public"."users_master" RENAME COLUMN "loyalty_score" TO "points_balance";

ALTER TABLE "public"."products" RENAME TO "inventory_items";
ALTER TABLE "public"."inventory_items" RENAME COLUMN "sku" TO "stock_code";

ALTER TABLE "public"."orders" RENAME TO "sales_transactions";
ALTER TABLE "public"."sales_transactions" RENAME COLUMN "order_date" TO "transaction_date";

ALTER TABLE "public"."order_items" RENAME TO "transaction_details";
ALTER TABLE "public"."transaction_details" RENAME COLUMN "unit_price" TO "price_at_sale";

ALTER TABLE "public"."audit_logs" RENAME TO "system_events";
ALTER TABLE "public"."system_events" RENAME COLUMN "table_name" TO "target_entity";