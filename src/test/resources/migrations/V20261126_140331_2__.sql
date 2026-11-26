DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_metadata";
DROP TABLE IF EXISTS "product_orders";
DROP TABLE IF EXISTS "user_profiles";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "users";
DROP USER IF EXISTS "app_admin";
DROP USER IF EXISTS "app_reader";
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL UNIQUE,
    "email" VARCHAR(255) NOT NULL UNIQUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "last_login" TIMESTAMP WITH TIME ZONE
);
CREATE TABLE "products" (
    "product_id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(50) NOT NULL UNIQUE,
    "name" VARCHAR(255) NOT NULL,
    "price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "user_profiles" (
    "profile_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL UNIQUE REFERENCES "users" ("id"),
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "bio" TEXT,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "product_orders" (
    "order_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL REFERENCES "users" ("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" DECIMAL(15, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE "order_items" (
    "item_id" SERIAL PRIMARY KEY,
    "order_id" INTEGER NOT NULL REFERENCES "product_orders" ("order_id"),
    "product_id" INTEGER NOT NULL REFERENCES "products" ("product_id"),
    "quantity" INTEGER NOT NULL,
    "price_at_purchase" DECIMAL(12, 2) NOT NULL
);
CREATE TABLE "product_metadata" (
    "meta_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER NOT NULL REFERENCES "products" ("product_id"),
    "key" VARCHAR(100) NOT NULL,
    "value" TEXT,
    "version" INTEGER DEFAULT 1
);
CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER NOT NULL REFERENCES "products" ("product_id"),
    "change_amount" INTEGER NOT NULL,
    "reason" VARCHAR(255),
    "log_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER "app_admin" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reader" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "users" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "user_profiles" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "product_orders" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "order_items" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "product_metadata" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "inventory_logs" TO "app_admin";
GRANT SELECT ON TABLE "users" TO "app_reader";
GRANT SELECT ON TABLE "products" TO "app_reader";
GRANT SELECT ON TABLE "user_profiles" TO "app_reader";
GRANT SELECT ON TABLE "product_orders" TO "app_reader";
GRANT SELECT ON TABLE "order_items" TO "app_reader";
GRANT SELECT ON TABLE "product_metadata" TO "app_reader";
GRANT SELECT ON TABLE "inventory_logs" TO "app_reader";
CREATE INDEX "idx_users_email" ON "users" ("email");
CREATE INDEX "idx_products_sku" ON "products" ("sku");
CREATE INDEX "idx_orders_user_id" ON "product_orders" ("user_id");
CREATE INDEX "idx_order_items_order_id" ON "order_items" ("order_id");
CREATE INDEX "idx_inventory_product_id" ON "inventory_logs" ("product_id");
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "product_orders" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "order_items" ADD COLUMN "discount_applied" DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE "user_profiles" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "inventory_logs" ADD COLUMN "performed_by" VARCHAR(100);
ALTER TABLE "product_metadata" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "users" ALTER COLUMN "username" SET DATA TYPE VARCHAR(300);
ALTER TABLE "products" ALTER COLUMN "name" SET DATA TYPE VARCHAR(500);
ALTER TABLE "inventory_logs" ALTER COLUMN "reason" SET DATA TYPE TEXT;
ALTER TABLE "product_orders" ALTER COLUMN "status" SET DATA TYPE VARCHAR(100);
INSERT INTO "users" ("username", "email") VALUES ('admin_user', 'admin@system.local');
INSERT INTO "products" ("sku", "name", "price") VALUES ('PROD-001', 'Default Product', 99.99);
INSERT INTO "user_profiles" ("user_id", "first_name", "last_name") VALUES (1, 'System', 'Administrator');
INSERT INTO "product_orders" ("user_id", "total_amount") VALUES (1, 99.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_purchase") VALUES (1, 1, 1, 99.99);
INSERT INTO "product_metadata" ("product_id", "key", "value") VALUES (1, 'color', 'blue');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (1, 10, 'Initial Stock');
INSERT INTO "users" ("username", "email") VALUES ('read_only_user', 'reader@system.local');
INSERT INTO "products" ("sku", "name", "price") VALUES ('PROD-002', 'Secondary Product', 49.50);
INSERT INTO "user_profiles" ("user_id", "first_name", "last_name") VALUES (2, 'Read', 'Only');
INSERT INTO "product_orders" ("user_id", "total_amount") VALUES (2, 49.50);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_purchase") VALUES (2, 2, 1, 49.50);
INSERT INTO "product_metadata" ("product_id", "key", "value") VALUES (2, 'size', 'large');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (2, 5, 'Initial Stock');
INSERT INTO "users" ("username", "email") VALUES ('service_account', 'service@system.local');
INSERT INTO "products" ("sku", "name", "price") VALUES ('PROD-003', 'Tertiary Product', 19.99);
INSERT INTO "user_profiles" ("user_id", "first_name", "last_name") VALUES (3, 'Service', 'Account');
INSERT INTO "product_orders" ("user_id", "total_amount") VALUES (3, 19.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_purchase") VALUES (3, 3, 2, 19.99);
INSERT INTO "product_metadata" ("product_id", "key", "value") VALUES (3, 'material', 'steel');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (3, 20, 'Initial Stock');
INSERT INTO "users" ("username", "email") VALUES ('manager_user', 'manager@system.local');
INSERT INTO "products" ("sku", "name", "price") VALUES ('PROD-004', 'Quaternary Product', 299.00);
INSERT INTO "user_profiles" ("user_id", "first_name", "last_name") VALUES (4, 'Manager', 'Account');
INSERT INTO "product_orders" ("user_id", "total_amount") VALUES (4, 299.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_purchase") VALUES (4, 4, 1, 299.00);
INSERT INTO "product_metadata" ("product_id", "key", "value") VALUES (4, 'warranty', '2 years');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (4, 2, 'Restock');
INSERT INTO "users" ("username", "email") VALUES ('support_user', 'support@system.local');
INSERT INTO "products" ("sku", "name", "price") VALUES ('PROD-005', 'Quinary Product', 5.00);
INSERT INTO "user_profiles" ("user_id", "first_name", "last_name") VALUES (5, 'Support', 'Staff');
INSERT INTO "product_orders" ("user_id", "total_amount") VALUES (5, 5.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_purchase") VALUES (5, 5, 5, 5.00);
INSERT INTO "product_metadata" ("product_id", "key", "value") VALUES (5, 'weight', '100g');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (5, 100, 'Initial Stock')