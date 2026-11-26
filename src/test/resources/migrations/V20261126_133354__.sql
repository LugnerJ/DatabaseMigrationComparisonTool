DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "audit_logs";
DROP ROLE IF EXISTS "billing_manager";
DROP ROLE IF EXISTS "accountant";

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER NOT NULL REFERENCES "categories" ("id"),
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" DECIMAL(19, 4) NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(50),
    "address" TEXT,
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL REFERENCES "customers" ("id"),
    "invoice_number" VARCHAR(50) UNIQUE NOT NULL,
    "status" VARCHAR(20) DEFAULT 'draft',
    "issue_date" DATE NOT NULL,
    "due_date" DATE NOT NULL,
    "total_amount" DECIMAL(19, 4) DEFAULT 0,
    "notes" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER NOT NULL REFERENCES "invoices" ("id"),
    "product_id" INTEGER NOT NULL REFERENCES "products" ("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(19, 4) NOT NULL,
    "total_price" DECIMAL(19, 4) NOT NULL,
    "description" TEXT
);

CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "action" VARCHAR(50),
    "record_id" INTEGER,
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE "billing_manager" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "accountant" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "categories" TO "billing_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "billing_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "billing_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "invoices" TO "billing_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "invoice_line_items" TO "billing_manager";
GRANT SELECT ON TABLE "audit_logs" TO "billing_manager";

GRANT SELECT ON TABLE "categories" TO "accountant";
GRANT SELECT ON TABLE "products" TO "accountant";
GRANT SELECT ON TABLE "customers" TO "accountant";
GRANT SELECT ON TABLE "invoices" TO "accountant";
GRANT SELECT ON TABLE "invoice_line_items" TO "accountant";
GRANT SELECT, INSERT ON TABLE "audit_logs" TO "accountant";

CREATE INDEX "idx_products_category" ON "products" ("category_id");
CREATE INDEX "idx_invoices_customer" ON "invoices" ("customer_id");
CREATE INDEX "idx_line_items_invoice" ON "invoice_line_items" ("invoice_id");
CREATE INDEX "idx_line_items_product" ON "invoice_line_items" ("product_id");
CREATE INDEX "idx_customers_email" ON "customers" ("email");
CREATE INDEX "idx_invoices_status" ON "invoices" ("status");

INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Electronic devices and gadgets'), ('Books', 'Print and digital media'), ('Clothing', 'Apparel and accessories');
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50), (1, 'ELEC-002', 'Laptop', 1299.99, 20), (2, 'BOOK-001', 'Database Design 101', 45.00, 100);
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com'), ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO "invoices" ("customer_id", "invoice_number", "issue_date", "due_date", "total_amount") VALUES (1, 'INV-2023-001', '2023-10-01', '2023-10-31', 744.99);
INSERT INTO "invoice_line_items" ("invoice_id", "product_id", "quantity", "unit_price", "total_price") VALUES (1, 1, 1, 699.99, 699.99), (1, 3, 1, 45.00, 45.00);

ALTER TABLE "categories" ADD COLUMN "is_system" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "reorder_level" INTEGER DEFAULT 10;
ALTER TABLE "customers" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoices" ADD COLUMN "is_paid" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "discount" DECIMAL(19, 4) DEFAULT 0;
ALTER TABLE "audit_logs" ADD COLUMN "details" TEXT;

UPDATE "products" SET "reorder_level" = 15 WHERE "category_id" = 1;
UPDATE "customers" SET "is_active" = TRUE WHERE "id" > 0;
UPDATE "invoices" SET "is_paid" = FALSE WHERE "status" = 'draft';
UPDATE "categories" SET "is_system" = TRUE WHERE "name" = 'Electronics';

DELETE FROM "audit_logs" WHERE "id" < 0;
DELETE FROM "invoice_line_items" WHERE "total_price" < 0;
DELETE FROM "invoices" WHERE "total_amount" < 0;
DELETE FROM "products" WHERE "stock_quantity" < 0;
DELETE FROM "customers" WHERE "email" IS NULL;

INSERT INTO "audit_logs" ("table_name", "action", "record_id", "changed_by", "details") VALUES ('products', 'UPDATE', 1, 'admin', 'Stock level adjusted');
INSERT INTO "audit_logs" ("table_name", "action", "record_id", "changed_by", "details") VALUES ('invoices', 'INSERT', 1, 'admin', 'Initial invoice creation');
INSERT INTO "audit_logs" ("table_name", "action", "record_id", "changed_by", "details") VALUES ('customers', 'INSERT', 1, 'admin', 'New customer registration');
INSERT INTO "audit_logs" ("table_name", "action", "record_id", "changed_by", "details") VALUES ('categories', 'UPDATE', 1, 'admin', 'Category status updated');

SELECT * FROM "products" WHERE "stock_quantity" < "reorder_level";
SELECT * FROM "invoices" WHERE "due_date" < CURRENT_DATE AND "is_paid" = FALSE;
SELECT * FROM "customers" WHERE "city" = 'New York';
SELECT * FROM "categories" WHERE "is_system" = TRUE;
SELECT * FROM "invoice_line_items" WHERE "discount" > 0;
SELECT * FROM "audit_logs" ORDER BY "change_timestamp" DESC LIMIT 10;