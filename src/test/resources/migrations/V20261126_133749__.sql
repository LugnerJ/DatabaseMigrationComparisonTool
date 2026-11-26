DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_user_v1";

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "priority_level" INTEGER DEFAULT 0,
    "metadata_info" JSON
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER,
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "price" NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    "stock_quantity" INTEGER DEFAULT 0,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_taxable" BOOLEAN DEFAULT TRUE,
    "weight" NUMERIC(10, 3),
    "dimensions" VARCHAR(100),
    "manufacturer" VARCHAR(255),
    "tags" TEXT[]
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "address_line2" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100),
    "registration_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "is_verified" BOOLEAN DEFAULT FALSE,
    "loyalty_points" INTEGER DEFAULT 0
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" NUMERIC(15, 2) DEFAULT 0.00,
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "tracking_number" VARCHAR(100),
    "is_gift" BOOLEAN DEFAULT FALSE,
    "notes" TEXT,
    "payment_method" VARCHAR(50),
    "discount_code" VARCHAR(50)
);

CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(12, 2) NOT NULL,
    "tax_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "discount_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER "app_user_v1" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "categories" TO "app_user_v1";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "app_user_v1";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "app_user_v1";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "orders" TO "app_user_v1";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "order_items" TO "app_user_v1";

GRANT USAGE, SELECT ON SEQUENCE "categories_id_seq" TO "app_user_v1";
GRANT USAGE, SELECT ON SEQUENCE "products_id_seq" TO "app_user_v1";
GRANT USAGE, SELECT ON SEQUENCE "customers_id_seq" TO "app_user_v1";
GRANT USAGE, SELECT ON SEQUENCE "orders_id_seq" TO "app_user_v1";
GRANT USAGE, SELECT ON SEQUENCE "order_items_id_seq" TO "app_user_v1";

ALTER TABLE "products" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "products" ADD COLUMN "archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "orders" ADD COLUMN "processed_at" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "refunded_amount" NUMERIC(12, 2) DEFAULT 0.00;

INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO "categories" ("name", "description") VALUES ('Books', 'Fiction and non-fiction');
INSERT INTO "categories" ("name", "description") VALUES ('Home', 'Furniture and appliances');
INSERT INTO "categories" ("name", "description") VALUES ('Garden', 'Outdoor and tools');
INSERT INTO "categories" ("name", "description") VALUES ('Sports', 'Equipment and apparel');
INSERT INTO "categories" ("name", "description") VALUES ('Toys', 'Games for kids');
INSERT INTO "categories" ("name", "description") VALUES ('Automotive', 'Car parts');
INSERT INTO "categories" ("name", "description") VALUES ('Music', 'Instruments');
INSERT INTO "categories" ("name", "description") VALUES ('Beauty', 'Personal care');
INSERT INTO "categories" ("name", "description") VALUES ('Health', 'Supplements');

INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Jane', 'Smith', 'jane@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Bob', 'Johnson', 'bob@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Alice', 'Williams', 'alice@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Charlie', 'Brown', 'charlie@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('David', 'Davis', 'david@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Eve', 'Miller', 'eve@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Frank', 'Wilson', 'frank@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Grace', 'Moore', 'grace@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Henry', 'Taylor', 'henry@example.com');

INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-001', 'Laptop', 999.99);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-002', 'Mouse', 25.50);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-003', 'Keyboard', 45.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-004', 'Monitor', 150.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-005', 'Headphones', 80.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-006', 'Webcam', 60.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-007', 'Desk', 200.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-008', 'Chair', 120.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-009', 'Lamp', 30.00);
INSERT INTO "products" ("sku", "name", "price") VALUES ('SKU-010', 'Speaker', 55.00);

INSERT INTO "orders" ("customer_id", "total_amount") VALUES (1, 1025.49);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (2, 45.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (3, 200.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (4, 150.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (5, 80.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (6, 60.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (7, 120.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (8, 30.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (9, 55.00);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (10, 999.99);

INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (1, 1, 1, 999.99, 999.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (1, 2, 1, 25.50, 25.50);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (2, 3, 1, 45.00, 45.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (3, 7, 1, 200.00, 200.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (4, 4, 1, 150.00, 150.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (5, 5, 1, 80.00, 80.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (6, 6, 1, 60.00, 60.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (7, 8, 1, 120.00, 120.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (8, 9, 1, 30.00, 30.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (9, 10, 1, 55.00, 55.00);