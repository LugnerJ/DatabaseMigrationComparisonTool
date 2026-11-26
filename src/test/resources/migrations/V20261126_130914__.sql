DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_details";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "db_read_only_user";
CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_read_only_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "category_id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "products" (
    "product_id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("category_id"),
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "base_price" DECIMAL(12, 2) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "customers" (
    "customer_id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "registered_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "order_id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("customer_id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "total_amount" DECIMAL(15, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE "product_details" (
    "detail_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER UNIQUE REFERENCES "products"("product_id"),
    "weight" DECIMAL(10, 2),
    "dimensions" VARCHAR(50),
    "manufacturer" VARCHAR(255),
    "warranty_period" INTEGER
);
CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products"("product_id"),
    "action_type" VARCHAR(50) NOT NULL,
    "quantity_changed" INTEGER NOT NULL,
    "performed_by" VARCHAR(100),
    "performed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON "categories" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "products" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "customers" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "orders" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "product_details" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "inventory_logs" TO "db_admin_user";
GRANT SELECT ON "categories" TO "db_read_only_user";
GRANT SELECT ON "products" TO "db_read_only_user";
GRANT SELECT ON "customers" TO "db_read_only_user";
GRANT SELECT ON "orders" TO "db_read_only_user";
GRANT SELECT ON "product_details" TO "db_read_only_user";
GRANT SELECT ON "inventory_logs" TO "db_read_only_user";
INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO "categories" ("name", "description") VALUES ('Furniture', 'Home and office furniture');
INSERT INTO "categories" ("name", "description") VALUES ('Stationery', 'Office supplies and paper');
INSERT INTO "categories" ("name", "description") VALUES ('Automotive', 'Car parts and accessories');
INSERT INTO "categories" ("name", "description") VALUES ('Apparel', 'Clothing and footwear');
INSERT INTO "products" ("category_id", "name", "sku", "base_price") VALUES (1, 'Laptop', 'LAP-001', 999.99);
INSERT INTO "products" ("category_id", "name", "sku", "base_price") VALUES (1, 'Mouse', 'MOU-002', 25.50);
INSERT INTO "products" ("category_id", "name", "sku", "base_price") VALUES (2, 'Desk', 'DSK-001', 150.00);
INSERT INTO "products" ("category_id", "name", "sku", "base_price") VALUES (3, 'Notebook', 'NOT-001', 5.00);
INSERT INTO "products" ("category_id", "name", "sku", "base_price") VALUES (4, 'Engine Oil', 'OIL-001', 30.00);
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Alice', 'Johnson', 'alice.j@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Bob', 'Brown', 'bob.b@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Charlie', 'Davis', 'charlie.d@example.com');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (1, 1025.49, 'completed');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (2, 150.00, 'pending');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (3, 5.00, 'shipped');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (4, 30.00, 'processing');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (5, 25.50, 'cancelled');
INSERT INTO "inventory_logs" ("product_id", "action_type", "quantity_changed", "performed_by") VALUES (1, 'STOCK_IN', 50, 'admin');
INSERT INTO "inventory_logs" ("product_id", "action_type", "quantity_changed", "performed_by") VALUES (2, 'STOCK_IN', 200, 'admin');
INSERT INTO "inventory_logs" ("product_id", "action_type", "quantity_changed", "performed_by") VALUES (3, 'STOCK_IN', 10, 'admin');
INSERT INTO "inventory_logs" ("product_id", "action_type", "quantity_changed", "performed_by") VALUES (4, 'STOCK_IN', 500, 'admin');
INSERT INTO "inventory_logs" ("product_id", "action_type", "quantity_changed", "performed_by") VALUES (5, 'STOCK_IN', 100, 'admin');
ALTER TABLE "categories" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "address" TEXT;
ALTER TABLE "orders" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "orders" ADD COLUMN "tax_amount" DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "stock_quantity" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "discount_percentage" DECIMAL(5, 2) DEFAULT 0.00;
ALTER TABLE "product_details" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "product_details" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "comments" TEXT;
ALTER TABLE "inventory_logs" ADD COLUMN "location_id" INTEGER DEFAULT 1;
ALTER TABLE "categories" ADD COLUMN "last_updated_by" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "created_by" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "status" VARCHAR(50) DEFAULT 'active';
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "product_details" ADD COLUMN "is_recyclable" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "meta_keywords" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "product_details" ADD COLUMN "origin_country" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "supplier_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "image_url" VARCHAR(1024);
ALTER TABLE "products" ADD COLUMN "image_url" VARCHAR(1024);
ALTER TABLE "customers" ADD COLUMN "newsletter_subscribed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "delivery_date" TIMESTAMP;
ALTER TABLE "product_details" ADD COLUMN "energy_rating" VARCHAR(20);
ALTER TABLE "inventory_logs" ADD COLUMN "storage_temperature" DECIMAL(5, 2);