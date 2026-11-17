DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_admin";
DROP USER IF EXISTS "app_reporter";

CREATE USER "app_admin" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories" ("id"),
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address" TEXT,
    "is_premium" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers" ("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "notes" TEXT
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders" ("id"),
    "issued_date" DATE DEFAULT CURRENT_DATE,
    "due_date" DATE,
    "amount_due" NUMERIC(15, 2) NOT NULL,
    "payment_status" VARCHAR(50) DEFAULT 'unpaid'
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER REFERENCES "invoices" ("id"),
    "product_id" INTEGER REFERENCES "products" ("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(15, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_admin";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_reporter";

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "shipping_method" VARCHAR(50);

INSERT INTO "categories" ("name", "slug", "description") VALUES ('Electronics', 'electronics', 'Electronic devices');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Books', 'books', 'Literary works');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Home', 'home', 'Home improvement');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Garden', 'garden', 'Plants and tools');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Software', 'software', 'Computer programs');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Toys', 'toys', 'Children games');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Beauty', 'beauty', 'Personal care');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Sports', 'sports', 'Physical training');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Automotive', 'automotive', 'Car parts');
INSERT INTO "categories" ("name", "slug", "description") VALUES ('Music', 'music', 'Musical recordings');

INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 100);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-002', 'Laptop', 1299.99, 50);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'BOOK-001', 'Postgres Guide', 45.00, 200);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'BOOK-002', 'SQL Patterns', 55.00, 150);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (3, 'HOME-001', 'Table Lamp', 25.00, 300);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (4, 'GARD-001', 'Garden Hose', 15.50, 80);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (5, 'SOFT-001', 'Database Pro', 199.99, 500);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (6, 'TOYS-001', 'Lego Set', 89.99, 40);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (7, 'BEAU-001', 'Face Cream', 35.00, 120);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (8, 'SPRT-001', 'Dumbbells', 49.99, 60);

INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('John', 'Doe', 'john.doe@example.com', '555-0101');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0102');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Bob', 'Johnson', 'bob.j@example.com', '555-0103');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Alice', 'Williams', 'alice.w@example.com', '555-0104');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Charlie', 'Brown', 'charlie.b@example.com', '555-0105');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('David', 'Davis', 'david.d@example.com', '555-0106');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Eve', 'Miller', 'eve.m@example.com', '555-0107');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Frank', 'Wilson', 'frank.w@example.com', '555-0108');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Grace', 'Taylor', 'grace.t@example.com', '555-0109');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone") VALUES ('Hank', 'Anderson', 'hank.a@example.com', '555-0110');

INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (1, 699.99, 'shipped');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (2, 1299.99, 'processing');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (3, 45.00, 'delivered');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (4, 55.00, 'pending');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (5, 25.00, 'shipped');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (6, 15.50, 'cancelled');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (7, 199.99, 'shipped');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (8, 89.99, 'delivered');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (9, 35.00, 'processing');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (10, 49.99, 'pending');

UPDATE "products" SET "is_active" = FALSE WHERE "stock_quantity" = 0;
UPDATE "customers" SET "is_premium" = TRUE WHERE "id" IN (1, 3, 5, 7, 9);
UPDATE "orders" SET "notes" = 'Express delivery requested' WHERE "status" = 'shipped';
UPDATE "products" SET "price" = "price" * 1.05 WHERE "category_id" = 1;
UPDATE "customers" SET "loyalty_points" = 100 WHERE "is_premium" = TRUE;
UPDATE "categories" SET "description" = UPPER("description");
UPDATE "invoices" SET "payment_status" = 'paid' WHERE "due_date" < CURRENT_DATE;
UPDATE "products" SET "warehouse_location" = 'A1' WHERE "id" <= 5;
UPDATE "products" SET "warehouse_location" = 'B2' WHERE "id" > 5;
UPDATE "orders" SET "shipping_method" = 'UPS' WHERE "status" = 'shipped';
UPDATE "orders" SET "shipping_method" = 'FedEx' WHERE "status" != 'shipped';