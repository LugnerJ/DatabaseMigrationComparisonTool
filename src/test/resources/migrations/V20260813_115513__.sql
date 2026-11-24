DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "audit_trail";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "users";
DROP ROLE IF EXISTS "admin_user";
DROP ROLE IF EXISTS "read_only_user";

CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(50) UNIQUE NOT NULL,
    "email" VARCHAR(100) UNIQUE NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(50) NOT NULL,
    "description" TEXT
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "name" VARCHAR(100) NOT NULL,
    "price" NUMERIC(10, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "sku" VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "users"("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(20) DEFAULT 'pending',
    "total_amount" NUMERIC(12, 2)
);

CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "price_at_time" NUMERIC(10, 2) NOT NULL
);

CREATE TABLE "audit_trail" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(50),
    "action" VARCHAR(20),
    "performed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "details" TEXT
);

CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER,
    "change_amount" INTEGER,
    "reason" VARCHAR(255),
    "created_on" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE "admin_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "read_only_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "admin_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "read_only_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "admin_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "read_only_user";

INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets'), ('Books', 'Physical and e-books'), ('Home', 'Furniture and decor'), ('Sports', 'Equipment and apparel'), ('Garden', 'Outdoor tools and plants');

INSERT INTO "users" ("username", "email") VALUES ('alice', 'alice@example.com'), ('bob', 'bob@example.com'), ('charlie', 'charlie@example.com'), ('dave', 'dave@example.com'), ('eve', 'eve@example.com');

INSERT INTO "products" ("category_id", "name", "price", "stock_quantity", "sku") VALUES (1, 'Laptop', 999.99, 10, 'LPT-001'), (1, 'Mouse', 25.50, 100, 'MOU-001'), (2, 'SQL Guide', 45.00, 50, 'BOK-001'), (3, 'Lamp', 30.00, 20, 'HOM-001'), (4, 'Tennis Racket', 120.00, 15, 'SPT-001');

INSERT INTO "orders" ("user_id", "total_amount") VALUES (1, 1024.99), (2, 45.00), (3, 30.00), (4, 120.00), (5, 25.50);

INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_time") VALUES (1, 1, 1, 999.99), (1, 2, 1, 25.00), (2, 3, 1, 45.00), (3, 4, 1, 30.00), (4, 5, 1, 120.00);

INSERT INTO "audit_trail" ("table_name", "action", "details") VALUES ('products', 'INSERT', 'Added new laptop'), ('users', 'INSERT', 'Added new user alice'), ('orders', 'INSERT', 'Created initial orders');

INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (1, 10, 'Initial Stock'), (2, 100, 'Initial Stock'), (3, 50, 'Initial Stock');

ALTER TABLE "products" ADD COLUMN "supplier_name" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "users" ADD COLUMN "address" TEXT;
ALTER TABLE "orders" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "orders" ADD COLUMN "delivery_date" TIMESTAMP;
ALTER TABLE "categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "audit_trail" ADD COLUMN "user_id" INTEGER;
ALTER TABLE "inventory_logs" ADD COLUMN "performed_by" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "discount" NUMERIC(5, 2);

INSERT INTO "products" ("category_id", "name", "price", "stock_quantity", "sku", "supplier_name") VALUES (5, 'Shovel', 15.00, 30, 'GAR-001', 'GreenWorld');
INSERT INTO "products" ("category_id", "name", "price", "stock_quantity", "sku", "supplier_name") VALUES (5, 'Rake', 12.00, 25, 'GAR-002', 'GreenWorld');
INSERT INTO "users" ("username", "email", "phone_number") VALUES ('frank', 'frank@test.com', '1234567890');
INSERT INTO "users" ("username", "email", "phone_number") VALUES ('grace', 'grace@test.com', '0987654321');
INSERT INTO "categories" ("name", "parent_id") VALUES ('Tech Accessories', 1);
INSERT INTO "categories" ("name", "parent_id") VALUES ('Gardening Tools', 5);
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason", "performed_by") VALUES (6, 30, 'Restock', 'admin_user');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason", "performed_by") VALUES (7, 25, 'Restock', 'admin_user');
INSERT INTO "audit_trail" ("table_name", "action", "details", "user_id") VALUES ('products', 'UPDATE', 'Updated stock', 1);
INSERT INTO "audit_trail" ("table_name", "action", "details", "user_id") VALUES ('products', 'UPDATE', 'Updated price', 1);

UPDATE "products" SET "price" = "price" * 1.05 WHERE "category_id" = 1;
UPDATE "users" SET "active" = FALSE WHERE "username" = 'bob';
UPDATE "orders" SET "status" = 'completed' WHERE "id" = 1;
UPDATE "order_items" SET "discount" = 0.05 WHERE "quantity" > 1;

COMMIT;