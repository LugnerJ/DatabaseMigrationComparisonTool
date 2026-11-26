DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_inventory";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP ROLE IF EXISTS "app_read_only";
DROP ROLE IF EXISTS "app_admin";
CREATE ROLE "app_read_only" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "app_admin" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone_number" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "address_line2" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100)
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(50) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "category" VARCHAR(100),
    "weight" DECIMAL(8, 3),
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" DECIMAL(15, 2) NOT NULL,
    "shipping_address" TEXT,
    "tracking_number" VARCHAR(100),
    "payment_method" VARCHAR(50),
    "notes" TEXT
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(12, 2) NOT NULL,
    "discount" DECIMAL(10, 2) DEFAULT 0.00
);
CREATE TABLE "product_inventory" (
    "id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products"("id"),
    "warehouse_id" INTEGER,
    "quantity" INTEGER NOT NULL,
    "last_updated" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "inventory_logs" (
    "id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products"("id"),
    "change_amount" INTEGER NOT NULL,
    "reason" VARCHAR(255),
    "log_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_read_only";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_admin";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "app_admin";
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "products" ADD COLUMN "supplier_id" INTEGER;
ALTER TABLE "orders" ADD COLUMN "tax_amount" DECIMAL(12, 2) DEFAULT 0.00;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "currency_code" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "tax_rate" DECIMAL(5, 4) DEFAULT 0.0000;
ALTER TABLE "customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "products" ADD COLUMN "reorder_level" INTEGER DEFAULT 10;
ALTER TABLE "orders" ADD COLUMN "delivery_estimate" DATE;
ALTER TABLE "customers" ADD COLUMN "membership_level" VARCHAR(20) DEFAULT 'bronze';
ALTER TABLE "products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "orders" ADD COLUMN "payment_status" VARCHAR(50) DEFAULT 'unpaid';
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "products" ADD COLUMN "energy_rating" VARCHAR(10);
ALTER TABLE "orders" ADD COLUMN "cancellation_reason" TEXT;
ALTER TABLE "customers" ADD COLUMN "company_name" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "processed_by" INTEGER;
ALTER TABLE "customers" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "origin_country" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "discount_code" VARCHAR(50);