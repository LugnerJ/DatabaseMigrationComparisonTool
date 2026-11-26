DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_user";
CREATE USER "app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "slug" VARCHAR(255) UNIQUE,
    "metadata_info" TEXT,
    "priority" INTEGER DEFAULT 0
);
CREATE TABLE "products" (
    "id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "price" NUMERIC(15, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "description" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_available" BOOLEAN DEFAULT TRUE,
    "weight" NUMERIC(10, 3),
    "dimensions" VARCHAR(50),
    "brand" VARCHAR(100),
    "manufacturer" VARCHAR(100),
    "warranty_period" INTEGER,
    "tags" TEXT,
    "featured" BOOLEAN DEFAULT FALSE,
    "discount_price" NUMERIC(15, 2),
    "supplier_id" INTEGER
);
CREATE TABLE "customers" (
    "id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(50),
    "address_line1" VARCHAR(255),
    "address_line2" VARCHAR(255),
    "city" VARCHAR(100),
    "state" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "is_verified" BOOLEAN DEFAULT FALSE,
    "notes" TEXT
);
CREATE TABLE "orders" (
    "id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" NUMERIC(15, 2) NOT NULL,
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "payment_method" VARCHAR(50),
    "tracking_number" VARCHAR(100),
    "delivery_date" TIMESTAMP,
    "notes" TEXT,
    "currency" VARCHAR(3) DEFAULT 'USD',
    "tax_amount" NUMERIC(15, 2),
    "discount_amount" NUMERIC(15, 2)
);
CREATE TABLE "order_items" (
    "id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(15, 2) NOT NULL,
    "subtotal" NUMERIC(15, 2) NOT NULL,
    "discount" NUMERIC(15, 2) DEFAULT 0,
    "tax" NUMERIC(15, 2) DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE, DELETE ON "categories" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "products" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "customers" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "orders" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "order_items" TO "app_user";
ALTER TABLE "products" ADD COLUMN "internal_code" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "is_serialized" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "reorder_level" INTEGER DEFAULT 10;
ALTER TABLE "products" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "last_restock_date" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "supplier_contact" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "minimum_order_qty" INTEGER DEFAULT 1;
ALTER TABLE "products" ADD COLUMN "maximum_order_qty" INTEGER DEFAULT 999;
ALTER TABLE "products" ADD COLUMN "is_taxable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "products" ADD COLUMN "tax_rate" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "country_of_origin" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "replacement_product_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "marketing_notes" TEXT;
ALTER TABLE "products" ADD COLUMN "technical_specifications" TEXT;
ALTER TABLE "products" ADD COLUMN "image_url" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "thumbnail_url" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "video_url" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "average_rating" NUMERIC(3, 2);
ALTER TABLE "products" ADD COLUMN "total_reviews" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "account_status" VARCHAR(50) DEFAULT 'active';
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "customers" ADD COLUMN "is_newsletter_subscriber" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "customers" ADD COLUMN "gender" VARCHAR(20);
ALTER TABLE "customers" ADD COLUMN "social_media_handle" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "alternate_email" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "credit_limit" NUMERIC(15, 2);
ALTER TABLE "customers" ADD COLUMN "tax_id" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "vat_number" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "is_wholesale" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "reference_source" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "membership_level" VARCHAR(50) DEFAULT 'bronze';
ALTER TABLE "customers" ADD COLUMN "last_interaction_date" TIMESTAMP;
ALTER TABLE "customers" ADD COLUMN "support_tier" VARCHAR(50) DEFAULT 'standard';
ALTER TABLE "customers" ADD COLUMN "is_blacklisted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "assigned_sales_rep_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "kyc_status" VARCHAR(50) DEFAULT 'pending';
ALTER TABLE "customers" ADD COLUMN "gdpr_consent_date" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "orders" ADD COLUMN "delivery_instruction" TEXT;
ALTER TABLE "orders" ADD COLUMN "warehouse_id" INTEGER;
ALTER TABLE "orders" ADD COLUMN "shipping_method" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "shipping_cost" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "orders" ADD COLUMN "handling_cost" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "orders" ADD COLUMN "insurance_cost" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "orders" ADD COLUMN "is_paid" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "payment_reference" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "payment_date" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "refunded_amount" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "orders" ADD COLUMN "cancellation_date" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "cancellation_reason" TEXT;
ALTER TABLE "orders" ADD COLUMN "approval_status" VARCHAR(50) DEFAULT 'approved';
ALTER TABLE "orders" ADD COLUMN "approver_id" INTEGER;
ALTER TABLE "orders" ADD COLUMN "is_exported" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "export_date" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "expiry_date" DATE;
ALTER TABLE "order_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "order_items" ADD COLUMN "return_date" TIMESTAMP;
ALTER TABLE "order_items" ADD COLUMN "is_replacement" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "original_item_id" INTEGER;
ALTER TABLE "order_items" ADD COLUMN "warranty_claim_id" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "customization_details" TEXT;
ALTER TABLE "order_items" ADD COLUMN "is_backordered" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "expected_availability_date" DATE;
ALTER TABLE "order_items" ADD COLUMN "warehouse_bin" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "picking_priority" INTEGER DEFAULT 0;
ALTER TABLE "order_items" ADD COLUMN "is_picked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "is_packed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "is_shipped" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "shipping_label_id" VARCHAR(255);
ALTER TABLE "order_items" ADD COLUMN "carrier_name" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "tracking_url" VARCHAR(500);
ALTER TABLE "order_items" ADD COLUMN "is_delivered" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "proof_of_delivery" VARCHAR(500)