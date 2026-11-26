DROP TABLE IF EXISTS "audit_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "report_reader";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "report_reader" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories" ("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "is_available" BOOLEAN DEFAULT TRUE,
    "metadata_json" JSON DEFAULT '{}',
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers" ("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(12, 2) DEFAULT 0,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT,
    "tracking_number" VARCHAR(100)
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders" ("id"),
    "product_id" INTEGER REFERENCES "products" ("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(12, 2) NOT NULL
);
CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "record_id" INTEGER,
    "action" VARCHAR(50),
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON "categories" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "products" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "order_items" TO "app_service_user";
GRANT SELECT, INSERT ON "audit_logs" TO "app_service_user";
GRANT SELECT ON "categories" TO "report_reader";
GRANT SELECT ON "customers" TO "report_reader";
GRANT SELECT ON "products" TO "report_reader";
GRANT SELECT ON "orders" TO "report_reader";
GRANT SELECT ON "order_items" TO "report_reader";
CREATE INDEX "idx_products_category" ON "products" ("category_id");
CREATE INDEX "idx_orders_customer" ON "orders" ("customer_id");
CREATE INDEX "idx_orders_date" ON "orders" ("order_date");
CREATE INDEX "idx_order_items_order" ON "order_items" ("order_id");
CREATE INDEX "idx_order_items_product" ON "order_items" ("product_id");
CREATE INDEX "idx_customers_email" ON "customers" ("email");
INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO "categories" ("name", "description") VALUES ('Books', 'Hardcover and softcover');
INSERT INTO "categories" ("name", "description") VALUES ('Clothing', 'Apparel and accessories');
INSERT INTO "categories" ("name", "description") VALUES ('Home', 'Furniture and decor');
INSERT INTO "categories" ("name", "description") VALUES ('Sports', 'Equipment and gear');
INSERT INTO "categories" ("name", "description") VALUES ('Toys', 'Games for kids');
INSERT INTO "categories" ("name", "description") VALUES ('Beauty', 'Cosmetics and skincare');
INSERT INTO "categories" ("name", "description") VALUES ('Automotive', 'Parts and accessories');
INSERT INTO "categories" ("name", "description") VALUES ('Garden', 'Tools and plants');
INSERT INTO "categories" ("name", "description") VALUES ('Music', 'Instruments and media');
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 100);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-002', 'Laptop', 1299.99, 50);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'BOOK-001', 'Database Design 101', 45.00, 200);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (3, 'CLOT-001', 'Cotton T-Shirt', 19.99, 500);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (4, 'HOME-001', 'Office Chair', 150.00, 30);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (5, 'SPRT-001', 'Running Shoes', 89.99, 150);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (6, 'TOYS-001', 'Lego Set', 59.99, 75);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (7, 'BEAU-001', 'Facial Serum', 35.00, 120);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (8, 'AUTO-001', 'Wiper Blades', 25.00, 200);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (9, 'GARD-001', 'Garden Hose', 40.00, 80);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (10, 'MUSI-001', 'Acoustic Guitar', 300.00, 20);
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Los Angeles');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Alice', 'Johnson', 'alice.j@example.com', 'Chicago');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Bob', 'Brown', 'bob.b@example.com', 'Houston');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 'Phoenix');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Eve', 'Wilson', 'eve.w@example.com', 'San Francisco');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Frank', 'Miller', 'frank.m@example.com', 'Seattle');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Grace', 'Taylor', 'grace.t@example.com', 'Miami');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Hank', 'Anderson', 'hank.a@example.com', 'Denver');
INSERT INTO "customers" ("first_name", "last_name", "email", "city") VALUES ('Ivy', 'Thomas', 'ivy.t@example.com', 'Austin');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (1, 799.98, 'shipped');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (2, 1299.99, 'processing');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (3, 45.00, 'delivered');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (4, 19.99, 'pending');
INSERT INTO "orders" ("customer_id", "total_amount", "status") VALUES (5, 150.00, 'shipped');
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (1, 1, 1, 699.99, 699.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (1, 4, 5, 19.99, 99.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (2, 2, 1, 1299.99, 1299.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (3, 3, 1, 45.00, 45.00);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (4, 4, 1, 19.99, 19.99);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (5, 5, 1, 150.00, 150.00);
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('orders', 1, 'UPDATE', 'system_admin');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('orders', 2, 'INSERT', 'system_admin');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('products', 1, 'UPDATE', 'inventory_manager');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('products', 2, 'UPDATE', 'inventory_manager');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('customers', 1, 'INSERT', 'web_user');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('customers', 2, 'INSERT', 'web_user');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('categories', 1, 'INSERT', 'admin');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('categories', 2, 'INSERT', 'admin');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('categories', 3, 'INSERT', 'admin');
INSERT INTO "audit_logs" ("table_name", "record_id", "action", "changed_by") VALUES ('categories', 4, 'INSERT', 'admin');