DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_details";
DROP TABLE IF EXISTS "product_categories";
DROP TABLE IF EXISTS "warehouse_locations";
DROP TABLE IF EXISTS "employee_roles";
DROP TABLE IF EXISTS "staff_members";
DROP TABLE IF EXISTS "access_keys";
DROP USER IF EXISTS "admin_user";
DROP USER IF EXISTS "reporting_user";
CREATE USER "admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "warehouse_locations" (
    "location_id" INT PRIMARY KEY,
    "zone_name" VARCHAR(50),
    "capacity_units" INT,
    "is_active" BOOLEAN DEFAULT TRUE,
    "last_audited" TIMESTAMP
);
CREATE TABLE "product_categories" (
    "category_id" SERIAL PRIMARY KEY,
    "category_name" VARCHAR(100),
    "tax_rate" NUMERIC(5, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "product_details" (
    "product_id" SERIAL PRIMARY KEY,
    "sku_code" VARCHAR(20) UNIQUE,
    "product_name" VARCHAR(255),
    "base_price" NUMERIC(12, 2),
    "category_id" INT REFERENCES "product_categories"("category_id"),
    "stock_count" INT DEFAULT 0
);
CREATE TABLE "staff_members" (
    "staff_id" SERIAL PRIMARY KEY,
    "full_name" VARCHAR(200),
    "email_address" VARCHAR(255),
    "hire_date" DATE,
    "is_manager" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INT REFERENCES "product_details"("product_id"),
    "location_id" INT REFERENCES "warehouse_locations"("location_id"),
    "transaction_type" VARCHAR(20),
    "quantity_changed" INT,
    "executed_by" INT REFERENCES "staff_members"("staff_id"),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "access_keys" (
    "key_id" SERIAL PRIMARY KEY,
    "key_string" TEXT,
    "staff_id" INT REFERENCES "staff_members"("staff_id"),
    "expires_at" TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON "warehouse_locations" TO "admin_user";
GRANT SELECT, INSERT, UPDATE ON "product_categories" TO "admin_user";
GRANT SELECT, INSERT, UPDATE ON "product_details" TO "admin_user";
GRANT SELECT, INSERT, UPDATE ON "staff_members" TO "admin_user";
GRANT SELECT, INSERT, UPDATE ON "inventory_logs" TO "admin_user";
GRANT SELECT ON "warehouse_locations" TO "reporting_user";
GRANT SELECT ON "product_categories" TO "reporting_user";
GRANT SELECT ON "product_details" TO "reporting_user";
GRANT SELECT ON "inventory_logs" TO "reporting_user";
INSERT INTO "warehouse_locations" ("location_id", "zone_name", "capacity_units", "is_active", "last_audited") VALUES (1, 'North-Alpha', 5000, TRUE, '2023-01-01 00:00:00');
INSERT INTO "warehouse_locations" ("location_id", "zone_name", "capacity_units", "is_active", "last_audited") VALUES (2, 'South-Beta', 7500, TRUE, '2023-02-01 00:00:00');
INSERT INTO "warehouse_locations" ("location_id", "zone_name", "capacity_units", "is_active", "last_audited") VALUES (3, 'East-Gamma', 3000, FALSE, '2022-12-15 00:00:00');
INSERT INTO "product_categories" ("category_name", "tax_rate") VALUES ('Electronics', 0.15);
INSERT INTO "product_categories" ("category_name", "tax_rate") VALUES ('Office Supplies', 0.08);
INSERT INTO "product_categories" ("category_name", "tax_rate") VALUES ('Furniture', 0.12);
INSERT INTO "product_details" ("sku_code", "product_name", "base_price", "category_id", "stock_count") VALUES ('ELEC-001', 'Monitor 27-inch', 299.99, 1, 50);
INSERT INTO "product_details" ("sku_code", "product_name", "base_price", "category_id", "stock_count") VALUES ('ELEC-002', 'Mechanical Keyboard', 89.50, 1, 120);
INSERT INTO "product_details" ("sku_code", "product_name", "base_price", "category_id", "stock_count") VALUES ('OFFI-001', 'Ballpoint Pen Box', 12.00, 2, 500);
INSERT INTO "staff_members" ("full_name", "email_address", "hire_date", "is_manager") VALUES ('Alice Smith', 'alice@company.com', '2020-05-15', TRUE);
INSERT INTO "staff_members" ("full_name", "email_address", "hire_date", "is_manager") VALUES ('Bob Jones', 'bob@company.com', '2021-03-10', FALSE);
INSERT INTO "inventory_logs" ("product_id", "location_id", "transaction_type", "quantity_changed", "executed_by") VALUES (1, 1, 'RESTOCK', 50, 1);
INSERT INTO "inventory_logs" ("product_id", "location_id", "transaction_type", "quantity_changed", "executed_by") VALUES (2, 2, 'RESTOCK', 120, 1);
INSERT INTO "inventory_logs" ("product_id", "location_id", "transaction_type", "quantity_changed", "executed_by") VALUES (3, 1, 'RESTOCK', 500, 2);
ALTER TABLE "product_details" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "staff_members" ADD COLUMN "department" VARCHAR(50);
ALTER TABLE "warehouse_locations" ADD COLUMN "climate_controlled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "product_categories" ADD COLUMN "is_taxable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "product_details" ADD COLUMN "manufacturer_id" INT;
ALTER TABLE "staff_members" ADD COLUMN "badge_number" INT;
ALTER TABLE "access_keys" ADD COLUMN "is_revoked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "warehouse_locations" ADD COLUMN "manager_id" INT;