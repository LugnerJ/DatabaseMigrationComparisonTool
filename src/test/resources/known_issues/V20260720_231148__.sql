DROP TABLE IF EXISTS ecom_inventory_log;
DROP TABLE IF EXISTS ecom_shipping_details;
DROP TABLE IF EXISTS ecom_reviews;
DROP TABLE IF EXISTS ecom_order_items;
DROP TABLE IF EXISTS ecom_orders;
DROP TABLE IF EXISTS ecom_products;
DROP TABLE IF EXISTS ecom_categories;
DROP TABLE IF EXISTS ecom_customers;

DROP USER IF EXISTS ecom_reporter_user;
DROP USER IF EXISTS ecom_app_user;
DROP USER IF EXISTS ecom_admin_user;

CREATE USER ecom_reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ecom_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ecom_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE ecom_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(200) NOT NULL UNIQUE,
    category_description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    meta_title VARCHAR(255),
    meta_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (parent_category_id) REFERENCES ecom_categories(category_id) ON DELETE CASCADE
);

CREATE TABLE ecom_products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    product_sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_slug VARCHAR(300) NOT NULL UNIQUE,
    short_description TEXT,
    long_description TEXT,
    retail_price NUMERIC(14, 4) NOT NULL,
    discount_price NUMERIC(14, 4),
    cost_price NUMERIC(14, 4) NOT NULL,
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    tax_rate NUMERIC(5, 2) DEFAULT 19.00 NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (category_id) REFERENCES ecom_categories(category_id) ON DELETE CASCADE
);

CREATE TABLE ecom_customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    password_hash VARCHAR(255) NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    billing_street VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    shipping_street VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    total_orders_count INTEGER DEFAULT 0 NOT NULL,
    total_spent_amount NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE ecom_orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'Unpaid' NOT NULL,
    payment_method VARCHAR(50),
    shipping_method VARCHAR(100),
    subtotal_amount NUMERIC(14, 4) NOT NULL,
    tax_amount NUMERIC(14, 4) NOT NULL,
    shipping_amount NUMERIC(14, 4) NOT NULL,
    discount_amount NUMERIC(14, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(14, 4) NOT NULL,
    promo_code VARCHAR(50),
    notes TEXT,
    tracking_number VARCHAR(100),
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES ecom_customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE ecom_order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_sku_snapshot VARCHAR(100) NOT NULL,
    product_name_snapshot VARCHAR(255) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 4) NOT NULL,
    discount_applied NUMERIC(14, 4) DEFAULT 0.0000 NOT NULL,
    tax_rate_snapshot NUMERIC(5, 2) NOT NULL,
    tax_amount NUMERIC(14, 4) NOT NULL,
    row_total NUMERIC(14, 4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (order_id) REFERENCES ecom_orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES ecom_products(product_id) ON DELETE CASCADE
);

CREATE TABLE ecom_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    rating INTEGER NOT NULL,
    review_title VARCHAR(200),
    review_text TEXT,
    is_approved BOOLEAN DEFAULT FALSE NOT NULL,
    helpful_votes_count INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (product_id) REFERENCES ecom_products(product_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES ecom_customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE ecom_shipping_details (
    shipping_detail_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE,
    carrier_name VARCHAR(100) NOT NULL,
    shipping_service VARCHAR(100) NOT NULL,
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    recipient_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    package_weight_kg NUMERIC(8, 3) NOT NULL,
    shipping_cost NUMERIC(14, 4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (order_id) REFERENCES ecom_orders(order_id) ON DELETE CASCADE
);

CREATE TABLE ecom_inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    previous_quantity INTEGER NOT NULL,
    new_quantity INTEGER NOT NULL,
    reference_order_id BIGINT,
    reason_description TEXT,
    logged_by_user VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (product_id) REFERENCES ecom_products(product_id) ON DELETE CASCADE,
    FOREIGN KEY (reference_order_id) REFERENCES ecom_orders(order_id) ON DELETE CASCADE
);

INSERT INTO ecom_categories (category_name, category_slug, category_description, meta_title, meta_description, parent_category_id)
VALUES
(
    'Electronics & Gadgets',
    'electronics-gadgets',
    'All kinds of electronics and high-tech devices including smartphones, laptops, and smart appliances.',
    'Buy Electronics Online | Best Tech Shop',
    'Find the best deals on standard and high-end consumer electronics with local warranty.',
    NULL
),
(
    'Home Appliances',
    'home-appliances',
    'Useful domestic appliances to simplify your dynamic lifestyle and modern home.',
    'Premium Home Appliances',
    'Browse refrigerators, vacuum cleaners, and smart ovens.',
    NULL
);

INSERT INTO ecom_categories (category_name, category_slug, category_description, meta_title, meta_description, parent_category_id)
VALUES
(
    'Laptops',
    'laptops',
    'High performance computing devices for gaming, business, and study.',
    'Gaming & Business Laptops for Sale',
    'Compare and buy powerful notebooks from top brands like Apple, Dell, Lenovo, and HP.',
    (SELECT category_id FROM ecom_categories WHERE category_slug = 'electronics-gadgets')
),
(
    'Smartphones',
    'smartphones',
    'Mobile phones with all operating systems and accessories.',
    'Unlocked New Smartphones & Accessories',
    'Browse Android devices and iPhones with great discounts.',
    (SELECT category_id FROM ecom_categories WHERE category_slug = 'electronics-gadgets')
);

INSERT INTO ecom_products (
    category_id, product_sku, product_name, product_slug,
    short_description, long_description, retail_price, discount_price, cost_price,
    quantity_in_stock, tax_rate, weight_kg
)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.category_slug FROM 1 FOR 3)) || '-' || LPAD(CAST(ROUND(ABS(SIN(x.idx) * 9999)) AS VARCHAR), 4, '0') || '-' || x.idx AS product_sku,
    CASE
        WHEN c.category_slug = 'laptops' THEN 'Notebook Pro Ultra Model ' || x.idx
        WHEN c.category_slug = 'smartphones' THEN 'SuperCell Phone Gen ' || x.idx
        WHEN c.category_slug = 'electronics-gadgets' THEN 'Generic Gadget Model ' || x.idx
        ELSE 'Appliance Deluxe v' || x.idx
    END AS product_name,
    CASE
        WHEN c.category_slug = 'laptops' THEN 'notebook-pro-ultra-' || x.idx || '-' || CAST(ROUND(ABS(COS(x.idx) * 100)) AS INTEGER)
        WHEN c.category_slug = 'smartphones' THEN 'supercell-phone-gen-' || x.idx || '-' || CAST(ROUND(ABS(COS(x.idx) * 100)) AS INTEGER)
        WHEN c.category_slug = 'electronics-gadgets' THEN 'generic-gadget-model-' || x.idx || '-' || CAST(ROUND(ABS(COS(x.idx) * 100)) AS INTEGER)
        ELSE 'appliance-deluxe-v' || x.idx || '-' || CAST(ROUND(ABS(COS(x.idx) * 100)) AS INTEGER)
    END AS product_slug,
    'Short overview detail for item number ' || x.idx AS short_description,
    'Detailed description with highly descriptive features ' || UPPER(c.category_name) || ' with optimal performance metrics based on parameters of scale index ' || x.idx AS long_description,
    ROUND(CAST(120.00 + (x.idx * 45.15) + (ABS(SIN(x.idx) * 12.50)) AS NUMERIC), 4) AS retail_price,
    ROUND(CAST((120.00 + (x.idx * 45.15) + (ABS(SIN(x.idx) * 12.50))) * 0.85 AS NUMERIC), 4) AS discount_price,
    ROUND(CAST((120.00 + (x.idx * 45.15) + (ABS(SIN(x.idx) * 12.50))) * 0.55 AS NUMERIC), 4) AS cost_price,
    CAST(ROUND(20 + (ABS(COS(x.idx) * 180))) AS INTEGER) AS quantity_in_stock,
    CASE WHEN x.idx % 2 = 0 THEN 19.00 ELSE 7.00 END AS tax_rate,
    ROUND(CAST(0.450 + (x.idx * 0.380) AS NUMERIC), 3) AS weight_kg
FROM
    ecom_categories c
CROSS JOIN
    (SELECT generate_series(1, 15) AS idx) x
WHERE
    c.parent_category_id IS NOT NULL OR c.category_slug = 'home-appliances';

INSERT INTO ecom_customers (
    first_name, last_name, email_address, phone_number, password_hash, is_verified,
    billing_street, billing_city, billing_state, billing_postal_code, billing_country,
    shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country
)
SELECT
    'CustomerFN_' || chr(CAST(65 + (i % 26) AS INTEGER)) || i AS first_name,
    'CustomerLN_' || chr(CAST(90 - (i % 26) AS INTEGER)) || i AS last_name,
    'customer_' || i || '@ecommerce-complex-domain.org' AS email_address,
    '+1-555-' || LPAD(CAST(i * 4321 AS VARCHAR), 7, '0') AS phone_number,
    'pbkdf2_sha256_hash_value_placeholder_string_for_migration_purposes_idx_' || i AS password_hash,
    CASE WHEN i % 3 = 0 THEN TRUE ELSE FALSE END AS is_verified,
    i || ' Main Corporate Blvd, Room ' || (i * 3) AS billing_street,
    'Metropolis Capital' AS billing_city,
    'NY' AS billing_state,
    LPAD(CAST(10000 + i AS VARCHAR), 5, '0') AS billing_postal_code,
    'United States' AS billing_country,
    i || ' Residential Way, Block ' || (i * 4) AS shipping_street,
    'Metropolis Capital' AS shipping_city,
    'NY' AS shipping_state,
    LPAD(CAST(10000 + i AS VARCHAR), 5, '0') AS shipping_postal_code,
    'United States' AS shipping_country
FROM
    generate_series(1, 25) AS i;

INSERT INTO ecom_orders (
    customer_id, order_number, order_status, payment_status, payment_method, shipping_method,
    subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, promo_code, notes
)
SELECT
    c.customer_id,
    'ORD-' || CAST(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP) AS BIGINT) || '-' || c.customer_id || '-' || ROUND(ABS(SIN(c.customer_id) * 100)) AS order_number,
    CASE
        WHEN c.customer_id % 4 = 0 THEN 'Delivered'
        WHEN c.customer_id % 4 = 1 THEN 'Shipped'
        WHEN c.customer_id % 4 = 2 THEN 'Processing'
        ELSE 'Pending'
    END AS order_status,
    CASE
        WHEN c.customer_id % 4 IN (0, 1, 2) THEN 'Paid'
        ELSE 'Unpaid'
    END AS payment_status,
    CASE
        WHEN c.customer_id % 3 = 0 THEN 'Credit Card'
        WHEN c.customer_id % 3 = 1 THEN 'PayPal'
        ELSE 'Bank Transfer'
    END AS payment_method,
    CASE
        WHEN c.customer_id % 2 = 0 THEN 'Standard Shipping'
        ELSE 'Express Dispatch'
    END AS shipping_method,
    0.0000 AS subtotal_amount,
    0.0000 AS tax_amount,
    12.5000 AS shipping_amount,
    0.0000 AS discount_amount,
    0.0000 AS total_amount,
    NULL AS promo_code,
    'Auto generated complex order migration entry.' AS notes
FROM
    ecom_customers c
WHERE
    c.customer_id <= 15;

INSERT INTO ecom_order_items (
    order_id, product_id, product_sku_snapshot, product_name_snapshot, quantity,
    unit_price, discount_applied, tax_rate_snapshot, tax_amount, row_total
)
SELECT
    o.order_id,
    p.product_id,
    p.product_sku AS product_sku_snapshot,
    p.product_name AS product_name_snapshot,
    CAST(1 + (o.order_id % 4) AS INTEGER) AS quantity,
    COALESCE(p.discount_price, p.retail_price) AS unit_price,
    CASE WHEN p.discount_price IS NOT NULL THEN (p.retail_price - p.discount_price) ELSE 0.0000 END AS discount_applied,
    p.tax_rate AS tax_rate_snapshot,
    ROUND(CAST((COALESCE(p.discount_price, p.retail_price) * CAST(1 + (o.order_id % 4) AS INTEGER)) * (p.tax_rate / 100.00) AS NUMERIC), 4) AS tax_amount,
    ROUND(CAST((COALESCE(p.discount_price, p.retail_price) * CAST(1 + (o.order_id % 4) AS INTEGER)) * (1.00 + (p.tax_rate / 100.00)) AS NUMERIC), 4) AS row_total
FROM
    ecom_orders o
INNER JOIN
    ecom_products p ON p.product_id = (
        SELECT product_id FROM ecom_products
        WHERE category_id IN (SELECT category_id FROM ecom_categories WHERE category_slug = 'laptops' OR category_slug = 'smartphones')
        ORDER BY product_id ASC LIMIT 1 OFFSET (o.order_id % 12)
    );

UPDATE ecom_orders o
SET
    subtotal_amount = s.calculated_subtotal,
    tax_amount = s.calculated_tax,
    shipping_amount = CASE WHEN s.calculated_subtotal > 450.00 THEN 0.0000 ELSE 12.5000 END,
    discount_amount = s.calculated_discount,
    total_amount = ROUND(CAST((s.calculated_subtotal + s.calculated_tax + (CASE WHEN s.calculated_subtotal > 450.00 THEN 0.0000 ELSE 12.5000 END) - s.calculated_discount) AS NUMERIC), 4)
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS calculated_subtotal,
        SUM(tax_amount) AS calculated_tax,
        SUM(quantity * discount_applied) AS calculated_discount
    FROM
        ecom_order_items
    GROUP BY
        order_id
) s
WHERE o.order_id = s.order_id;

UPDATE ecom_customers c
SET
    total_orders_count = COALESCE(o.orders_count, 0),
    total_spent_amount = COALESCE(o.total_spent, 0.0000)
FROM (
    SELECT
        customer_id,
        COUNT(order_id) AS orders_count,
        SUM(total_amount) AS total_spent
    FROM
        ecom_orders
    GROUP BY
        customer_id
) o
WHERE c.customer_id = o.customer_id;

INSERT INTO ecom_reviews (product_id, customer_id, rating, review_title, review_text, is_approved, helpful_votes_count)
SELECT
    p.product_id,
    c.customer_id,
    CAST(3 + (p.product_id % 3) AS INTEGER) AS rating,
    'Great evaluation statement for review item number: ' || p.product_id AS review_title,
    'The standard item under catalog code ' || p.product_sku || ' performs adequately with acceptable structural parameters. Fully validated by internal processes.',
    TRUE AS is_approved,
    CAST(ROUND(ABS(SIN(c.customer_id) * 80)) AS INTEGER) AS helpful_votes_count
FROM
    ecom_products p
CROSS JOIN
    ecom_customers c
WHERE
    p.product_id BETWEEN 1 AND 12
    AND c.customer_id <= 3;

INSERT INTO ecom_shipping_details (
    order_id, carrier_name, shipping_service, estimated_delivery_date, actual_delivery_date,
    recipient_name, address_line_1, address_line_2, city, state, postal_code, country, package_weight_kg, shipping_cost
)
SELECT
    o.order_id,
    'Federal Express Delivery Service' AS carrier_name,
    'Priority Air Freight standard' AS shipping_service,
    CAST(CURRENT_DATE + INTERVAL '4 days' AS DATE) AS estimated_delivery_date,
    CASE WHEN o.order_status = 'Delivered' THEN CAST(CURRENT_DATE + INTERVAL '3 days' AS DATE) ELSE NULL END AS actual_delivery_date,
    c.first_name || ' ' || c.last_name AS recipient_name,
    c.shipping_street,
    NULL AS address_line_2,
    c.shipping_city,
    c.shipping_state,
    c.shipping_postal_code,
    c.shipping_country,
    ROUND(CAST(1.80 + (o.order_id * 0.95) AS NUMERIC), 3) AS package_weight_kg,
    o.shipping_amount AS shipping_cost
FROM
    ecom_orders o
INNER JOIN
    ecom_customers c ON o.customer_id = c.customer_id;

INSERT INTO ecom_inventory_log (
    product_id, transaction_type, quantity_changed, previous_quantity, new_quantity, reference_order_id, reason_description, logged_by_user
)
SELECT
    p.product_id,
    'Restock Transaction Event' AS transaction_type,
    150 AS quantity_changed,
    p.quantity_in_stock AS previous_quantity,
    p.quantity_in_stock + 150 AS new_quantity,
    NULL AS reference_order_id,
    'Initial complex system migration batch inventory adjustment execution' AS reason_description,
    'system_migration_processor' AS logged_by_user
FROM
    ecom_products p;

GRANT SELECT ON ecom_categories TO ecom_reporter_user;
GRANT SELECT ON ecom_products TO ecom_reporter_user;
GRANT SELECT ON ecom_customers TO ecom_reporter_user;
GRANT SELECT ON ecom_orders TO ecom_reporter_user;
GRANT SELECT ON ecom_order_items TO ecom_reporter_user;
GRANT SELECT ON ecom_reviews TO ecom_reporter_user;
GRANT SELECT ON ecom_shipping_details TO ecom_reporter_user;
GRANT SELECT ON ecom_inventory_log TO ecom_reporter_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_categories TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_products TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_customers TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_orders TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_order_items TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_reviews TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_shipping_details TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecom_inventory_log TO ecom_app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ecom_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO ecom_admin_user;