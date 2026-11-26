DROP TABLE IF EXISTS "logistics_shipments";
DROP TABLE IF EXISTS "logistics_items";
DROP TABLE IF EXISTS "logistics_warehouses";
DROP TABLE IF EXISTS "logistics_employees";
DROP TABLE IF EXISTS "finance_transactions";
DROP TABLE IF EXISTS "finance_accounts";
DROP TABLE IF EXISTS "system_metadata";
DROP ROLE IF EXISTS "logistics_manager";
DROP ROLE IF EXISTS "finance_auditor";
CREATE TABLE "logistics_warehouses" (
    "id" SERIAL PRIMARY KEY,
    "warehouse_code" VARCHAR(20) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "location_lat" NUMERIC(9, 6),
    "location_long" NUMERIC(9, 6),
    "capacity_sqft" INTEGER,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "logistics_items" (
    "id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "description" TEXT,
    "unit_weight" NUMERIC(10, 2),
    "category" VARCHAR(100),
    "last_updated" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "logistics_shipments" (
    "id" SERIAL PRIMARY KEY,
    "shipment_number" VARCHAR(50) UNIQUE NOT NULL,
    "warehouse_id" INTEGER REFERENCES "logistics_warehouses"("id"),
    "item_id" INTEGER REFERENCES "logistics_items"("id"),
    "quantity" INTEGER,
    "shipment_date" DATE,
    "status" VARCHAR(50),
    "priority_level" INTEGER DEFAULT 1
);
CREATE TABLE "logistics_employees" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" VARCHAR(20) UNIQUE NOT NULL,
    "full_name" VARCHAR(255),
    "department" VARCHAR(100),
    "hire_date" DATE,
    "base_salary" NUMERIC(15, 2)
);
CREATE TABLE "finance_accounts" (
    "id" SERIAL PRIMARY KEY,
    "account_number" VARCHAR(30) UNIQUE NOT NULL,
    "account_name" VARCHAR(255),
    "account_type" VARCHAR(50),
    "balance" NUMERIC(18, 2) DEFAULT 0.00
);
CREATE TABLE "finance_transactions" (
    "id" SERIAL PRIMARY KEY,
    "transaction_ref" VARCHAR(100) UNIQUE NOT NULL,
    "account_id" INTEGER REFERENCES "finance_accounts"("id"),
    "amount" NUMERIC(18, 2),
    "transaction_type" VARCHAR(20),
    "executed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "system_metadata" (
    "id" SERIAL PRIMARY KEY,
    "key" VARCHAR(100) UNIQUE NOT NULL,
    "value" TEXT,
    "environment" VARCHAR(50)
);
CREATE ROLE "logistics_manager" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "finance_auditor" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON "logistics_warehouses" TO "logistics_manager";
GRANT SELECT, INSERT, UPDATE ON "logistics_items" TO "logistics_manager";
GRANT SELECT, INSERT, UPDATE ON "logistics_shipments" TO "logistics_manager";
GRANT SELECT ON "logistics_employees" TO "logistics_manager";
GRANT SELECT ON "finance_accounts" TO "finance_auditor";
GRANT SELECT ON "finance_transactions" TO "finance_auditor";
GRANT SELECT ON "system_metadata" TO "finance_auditor";
INSERT INTO "logistics_warehouses" ("warehouse_code", "name", "location_lat", "location_long", "capacity_sqft") VALUES ('WH-001', 'Central Hub', 45.523062, -122.676482, 50000);
INSERT INTO "logistics_warehouses" ("warehouse_code", "name", "location_lat", "location_long", "capacity_sqft") VALUES ('WH-002', 'East Facility', 40.712776, -74.005974, 75000);
INSERT INTO "logistics_items" ("sku", "description", "unit_weight", "category") VALUES ('ITEM-X100', 'Standard Widget', 1.50, 'Electronics');
INSERT INTO "logistics_items" ("sku", "description", "unit_weight", "category") VALUES ('ITEM-Y200', 'Heavy Component', 25.00, 'Industrial');
INSERT INTO "logistics_employees" ("employee_id", "full_name", "department", "hire_date", "base_salary") VALUES ('EMP-99', 'John Doe', 'Operations', '2020-01-15', 65000.00);
INSERT INTO "finance_accounts" ("account_number", "account_name", "account_type", "balance") VALUES ('ACC-88001', 'Operational Funds', 'Checking', 150000.50);
INSERT INTO "finance_accounts" ("account_number", "account_name", "account_type", "balance") VALUES ('ACC-88002', 'Reserve Funds', 'Savings', 500000.00);
INSERT INTO "system_metadata" ("key", "value", "environment") VALUES ('DB_VERSION', '1.0.0', 'PRODUCTION');
INSERT INTO "system_metadata" ("key", "value", "environment") VALUES ('MAX_RETRIES', '5', 'PRODUCTION');
INSERT INTO "system_metadata" ("key", "value", "environment") VALUES ('MAINTENANCE_MODE', 'FALSE', 'PRODUCTION');
INSERT INTO "system_metadata" ("key", "value", "environment") VALUES ('LOGGING_LEVEL', 'INFO', 'PRODUCTION');
INSERT INTO "system_metadata" ("key", "value", "environment") VALUES ('REGION', 'US-WEST-2', 'PRODUCTION');
ALTER TABLE "logistics_warehouses" ADD COLUMN "manager_email" VARCHAR(255);
ALTER TABLE "logistics_items" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "logistics_shipments" ADD COLUMN "priority_code" VARCHAR(10);
ALTER TABLE "logistics_employees" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "finance_accounts" ADD COLUMN "currency_code" VARCHAR(3);
ALTER TABLE "finance_transactions" ADD COLUMN "merchant_id" INTEGER;
ALTER TABLE "system_metadata" ADD COLUMN "last_modified_by" VARCHAR(100);
UPDATE "logistics_warehouses" SET "manager_email" = 'mgr@wh001.example.com' WHERE "warehouse_code" = 'WH-001';
UPDATE "logistics_warehouses" SET "manager_email" = 'mgr@wh002.example.com' WHERE "warehouse_code" = 'WH-002';
UPDATE "logistics_items" SET "is_discontinued" = TRUE WHERE "sku" = 'ITEM-X100';
UPDATE "finance_accounts" SET "currency_code" = 'USD' WHERE "account_type" = 'Checking';
UPDATE "finance_accounts" SET "currency_code" = 'USD' WHERE "account_type" = 'Savings';
UPDATE "system_metadata" SET "last_modified_by" = 'ADMIN_SYSTEM' WHERE "key" = 'DB_VERSION';
UPDATE "system_metadata" SET "last_modified_by" = 'ADMIN_SYSTEM' WHERE "key" = 'MAX_RETRIES';
UPDATE "system_metadata" SET "last_modified_by" = 'ADMIN_SYSTEM' WHERE "key" = 'MAINTENANCE_MODE';
UPDATE "system_metadata" SET "last_modified_by" = 'ADMIN_SYSTEM' WHERE "key" = 'LOGGING_LEVEL';
UPDATE "system_metadata" SET "last_modified_by" = 'ADMIN_SYSTEM' WHERE "key" = 'REGION';