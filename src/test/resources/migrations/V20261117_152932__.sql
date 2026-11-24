DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "billing_service";
CREATE USER "billing_service" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER NOT NULL REFERENCES "categories"("id"),
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(50),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL REFERENCES "customers"("id"),
    "invoice_number" VARCHAR(50) UNIQUE NOT NULL,
    "issue_date" DATE NOT NULL,
    "due_date" DATE NOT NULL,
    "total_amount" DECIMAL(15, 2) NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "notes" TEXT,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER NOT NULL REFERENCES "invoices"("id"),
    "product_id" INTEGER NOT NULL REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(12, 2) NOT NULL,
    "total_price" DECIMAL(15, 2) NOT NULL,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON "categories" TO "billing_service";
GRANT SELECT, INSERT, UPDATE ON "products" TO "billing_service";
GRANT SELECT, INSERT, UPDATE ON "customers" TO "billing_service";
GRANT SELECT, INSERT, UPDATE ON "invoices" TO "billing_service";
GRANT SELECT, INSERT, UPDATE ON "invoice_line_items" TO "billing_service";
CREATE INDEX "idx_products_sku" ON "products"("sku");
CREATE INDEX "idx_products_category" ON "products"("category_id");
CREATE INDEX "idx_invoices_customer" ON "invoices"("customer_id");
CREATE INDEX "idx_invoices_status" ON "invoices"("status");
CREATE INDEX "idx_line_items_invoice" ON "invoice_line_items"("invoice_id");
INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Electronic devices and gadgets');
INSERT INTO "categories" ("name", "description") VALUES ('Office Supplies', 'General office equipment');
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'LAPTOP-001', 'High Performance Laptop', 1200.00, 50);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'MOUSE-001', 'Wireless Mouse', 25.00, 200);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'PAPER-A4', 'A4 Printer Paper', 5.50, 1000);
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "invoices" ("customer_id", "invoice_number", "issue_date", "due_date", "total_amount", "status") VALUES (1, 'INV-2023-001', '2023-10-01', '2023-10-31', 1225.00, 'PENDING');
INSERT INTO "invoice_line_items" ("invoice_id", "product_id", "quantity", "unit_price", "total_price") VALUES (1, 1, 1, 1200.00, 1200.00);
INSERT INTO "invoice_line_items" ("invoice_id", "product_id", "quantity", "unit_price", "total_price") VALUES (1, 2, 1, 25.00, 25.00);
ALTER TABLE "categories" ADD COLUMN "internal_code" VARCHAR(10);
ALTER TABLE "products" ADD COLUMN "warranty_months" INTEGER DEFAULT 12;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "invoices" ADD COLUMN "tax_amount" DECIMAL(12, 2) DEFAULT 0.00;
ALTER TABLE "invoice_line_items" ADD COLUMN "discount" DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE "products" RENAME COLUMN "is_active" TO "active_status";
ALTER TABLE "customers" RENAME COLUMN "phone" TO "contact_number";
ALTER TABLE "invoices" RENAME COLUMN "notes" TO "remarks";
ALTER TABLE "invoice_line_items" RENAME COLUMN "total_price" TO "line_total";
ALTER TABLE "categories" RENAME TO "product_categories";
ALTER TABLE "products" RENAME TO "inventory_items";
ALTER TABLE "customers" RENAME TO "client_accounts";
ALTER TABLE "invoices" RENAME TO "billing_invoices";
ALTER TABLE "invoice_line_items" RENAME TO "billing_line_items";