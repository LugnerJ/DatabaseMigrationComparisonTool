DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "reporting_user";
DROP USER IF EXISTS "application_user";

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address" TEXT,
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "invoice_date" DATE NOT NULL,
    "due_date" DATE NOT NULL,
    "status" VARCHAR(50) NOT NULL,
    "total_amount" NUMERIC(15, 2) DEFAULT 0.00,
    "notes" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER REFERENCES "invoices"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(15, 2) NOT NULL
);

CREATE USER "application_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "categories" TO "application_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "application_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "application_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "invoices" TO "application_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "invoice_line_items" TO "application_user";

GRANT SELECT ON TABLE "categories" TO "reporting_user";
GRANT SELECT ON TABLE "products" TO "reporting_user";
GRANT SELECT ON TABLE "customers" TO "reporting_user";
GRANT SELECT ON TABLE "invoices" TO "reporting_user";
GRANT SELECT ON TABLE "invoice_line_items" TO "reporting_user";

GRANT USAGE, SELECT ON SEQUENCE "categories_id_seq" TO "application_user";
GRANT USAGE, SELECT ON SEQUENCE "products_id_seq" TO "application_user";
GRANT USAGE, SELECT ON SEQUENCE "customers_id_seq" TO "application_user";
GRANT USAGE, SELECT ON SEQUENCE "invoices_id_seq" TO "application_user";
GRANT USAGE, SELECT ON SEQUENCE "invoice_line_items_id_seq" TO "application_user";

INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets'), ('Books', 'Paperback and hardcover'), ('Clothing', 'Apparel and accessories');
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50), (1, 'ELEC-002', 'Laptop', 1200.00, 20), (2, 'BOOK-001', 'Database Design', 45.00, 100);
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('John', 'Doe', 'john.doe@example.com', 'New York'), ('Jane', 'Smith', 'jane.smith@example.com', 'London');
INSERT INTO "invoices" ("customer_id", "invoice_date", "due_date", "status", "total_amount") VALUES (1, '2023-10-01', '2023-10-31', 'PAID', 1245.00);
INSERT INTO "invoice_line_items" ("invoice_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (1, 1, 1, 699.99, 699.99), (1, 2, 1, 1200.00, 1200.00);

ALTER TABLE "customers" ADD COLUMN "loyalty_score" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "tax_amount" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "invoice_line_items" ADD COLUMN "discount_percentage" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "invoices" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "categories" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;