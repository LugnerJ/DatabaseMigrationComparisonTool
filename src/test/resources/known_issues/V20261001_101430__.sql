DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGINT PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    user_tier VARCHAR(50) NOT NULL DEFAULT 'STANDARD',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id BIGINT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    cost_price NUMERIC(12, 4) NOT NULL,
    retail_price NUMERIC(12, 4) NOT NULL,
    stock_quantity INTEGER NOT NULL,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    order_status VARCHAR(50) NOT NULL,
    subtotal NUMERIC(12, 4) NOT NULL,
    tax_amount NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) NOT NULL,
    grand_total NUMERIC(12, 4) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGINT PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    item_discount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    item_tax NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    total_price NUMERIC(12, 4) NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGINT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id BIGINT NOT NULL,
    performed_by VARCHAR(150) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    logged_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

INSERT INTO app_users (
    user_id, 
    username, 
    email, 
    password_hash, 
    is_active, 
    user_tier, 
    created_at, 
    updated_at
) VALUES (
    1001,
    LOWER(SUBSTRING('ALICE_SMITH_ADMIN' FROM 1 FOR 5)) || '_' || LOWER(SUBSTRING('ALICE_SMITH_ADMIN' FROM 7 FOR 5)),
    LOWER(SUBSTRING('ALICE_SMITH_ADMIN' FROM 1 FOR 5)) || '.' || LOWER(SUBSTRING('ALICE_SMITH_ADMIN' FROM 7 FOR 5)) || '@' || 'enterprise-platform.org',
    MD5('iAmAHighlySecure!Password!1' || '_salt_value_9938'),
    TRUE,
    CASE
        WHEN POSITION('ADMIN' IN 'ALICE_SMITH_ADMIN') > 0 THEN 'PLATINUM'
        ELSE 'STANDARD'
    END,
    NOW() - INTERVAL '365 days',
    NOW() - INTERVAL '180 days'
);

INSERT INTO app_users (
    user_id, 
    username, 
    email, 
    password_hash, 
    is_active, 
    user_tier, 
    created_at, 
    updated_at
) VALUES (
    1002,
    LOWER(SUBSTRING('BOB_JOHNSON_GUEST' FROM 1 FOR 3)) || '_' || LOWER(SUBSTRING('BOB_JOHNSON_GUEST' FROM 5 FOR 7)),
    LOWER(SUBSTRING('BOB_JOHNSON_GUEST' FROM 1 FOR 3)) || '.' || LOWER(SUBSTRING('BOB_JOHNSON_GUEST' FROM 5 FOR 7)) || '@' || 'customer-portal.net',
    MD5('iAmAHighlySecure!Password!1' || '_salt_value_1042'),
    TRUE,
    CASE
        WHEN POSITION('ADMIN' IN 'BOB_JOHNSON_GUEST') > 0 THEN 'PLATINUM'
        WHEN POSITION('GUEST' IN 'BOB_JOHNSON_GUEST') > 0 THEN 'BASIC'
        ELSE 'STANDARD'
    END,
    NOW() - INTERVAL '200 days',
    NOW() - INTERVAL '10 days'
);

INSERT INTO app_users (
    user_id, 
    username, 
    email, 
    password_hash, 
    is_active, 
    user_tier, 
    created_at, 
    updated_at
) VALUES (
    1003,
    LOWER(SUBSTRING('CHARLIE_BROWN_STAFF' FROM 1 FOR 7)) || '_' || LOWER(SUBSTRING('CHARLIE_BROWN_STAFF' FROM 9 FOR 5)),
    LOWER(SUBSTRING('CHARLIE_BROWN_STAFF' FROM 1 FOR 7)) || '.' || LOWER(SUBSTRING('CHARLIE_BROWN_STAFF' FROM 9 FOR 5)) || '@' || 'internal-ops.biz',
    MD5('iAmAHighlySecure!Password!1' || '_salt_value_7356'),
    FALSE,
    CASE
        WHEN POSITION('STAFF' IN 'CHARLIE_BROWN_STAFF') > 0 THEN 'GOLD'
        ELSE 'STANDARD'
    END,
    NOW() - INTERVAL '150 days',
    NOW() - INTERVAL '120 days'
);

INSERT INTO categories (
    category_id, 
    category_name, 
    description, 
    is_visible, 
    created_at
) VALUES (
    501,
    UPPER('Electronics'),
    'High-end consumer electronics including computational machinery, processing units, microcontrollers, and modern communication utilities.',
    TRUE,
    NOW() - INTERVAL '300 days'
);

INSERT INTO categories (
    category_id, 
    category_name, 
    description, 
    is_visible, 
    created_at
) VALUES (
    502,
    UPPER('Office Supplies'),
    'Comprehensive supply solutions for enterprise scale business spaces, ergonomic furniture, paper utilities, and desktop storage units.',
    TRUE,
    NOW() - INTERVAL '250 days'
);

INSERT INTO categories (
    category_id, 
    category_name, 
    description, 
    is_visible, 
    created_at
) VALUES (
    503,
    UPPER('Apparel & Fashion'),
    'Sustainably sourced fabrics, modular activewear, weather-resistant outer garments, and ergonomic protective clothing options.',
    FALSE,
    NOW() - INTERVAL '200 days'
);

INSERT INTO products (
    product_id, 
    category_id, 
    product_name, 
    sku, 
    cost_price, 
    retail_price, 
    stock_quantity, 
    is_available, 
    created_at, 
    updated_at
) VALUES (
    2001,
    501,
    'Quantum X1 Microprocessor',
    'SKU-QNTM-X1-501-A',
    125.5000,
    ROUND((125.5000 * 1.65) + COALESCE(NULL, 12.99), 4),
    CAST(COALESCE(NULL, '500') AS INTEGER) - 25,
    TRUE,
    NOW() - INTERVAL '180 days',
    NOW() - INTERVAL '90 days'
);

INSERT INTO products (
    product_id, 
    category_id, 
    product_name, 
    sku, 
    cost_price, 
    retail_price, 
    stock_quantity, 
    is_available, 
    created_at, 
    updated_at
) VALUES (
    2002,
    501,
    'OLED Display Panel 27Inch',
    'SKU-OLED-27-501-B',
    210.0000,
    ROUND((210.0000 * 1.45) + (CASE WHEN 210.0000 > 200 THEN 25.50 ELSE 10.00 END), 4),
    150,
    TRUE,
    NOW() - INTERVAL '120 days',
    NOW() - INTERVAL '30 days'
);

INSERT INTO products (
    product_id, 
    category_id, 
    product_name, 
    sku, 
    cost_price, 
    retail_price, 
    stock_quantity, 
    is_available, 
    created_at, 
    updated_at
) VALUES (
    2003,
    502,
    'Ergonomic Task Chair Alpha',
    'SKU-ERGO-CH-502-C',
    85.0000,
    ROUND((85.0000 * 1.80) - (CASE WHEN 85.0000 < 100.00 THEN 5.00 ELSE 15.00 END), 4),
    80,
    TRUE,
    NOW() - INTERVAL '90 days',
    NOW() - INTERVAL '45 days'
);

INSERT INTO orders (
    order_id, 
    user_id, 
    order_date, 
    order_status, 
    subtotal, 
    tax_amount, 
    discount_amount, 
    grand_total, 
    shipping_address, 
    billing_address
) VALUES (
    8001,
    1001,
    NOW() - INTERVAL '30 days',
    'COMPLETED',
    220.0650,
    ROUND(220.0650 * 0.19, 4),
    CASE
        WHEN (SELECT user_tier FROM app_users WHERE user_id = 1001) = 'PLATINUM' THEN ROUND(220.0650 * 0.10, 4)
        ELSE 0.0000
    END,
    ROUND((220.0650 + (220.0650 * 0.19)) - (CASE WHEN (SELECT user_tier FROM app_users WHERE user_id = 1001) = 'PLATINUM' THEN ROUND(220.0650 * 0.10, 4) ELSE 0.0000 END), 4),
    '123 Corporate Blvd, Suite 400, Innovation District, Metropolis, NY 10001',
    '123 Corporate Blvd, Suite 400, Innovation District, Metropolis, NY 10001'
);

INSERT INTO orders (
    order_id, 
    user_id, 
    order_date, 
    order_status, 
    subtotal, 
    tax_amount, 
    discount_amount, 
    grand_total, 
    shipping_address, 
    billing_address
) VALUES (
    8002,
    1002,
    NOW() - INTERVAL '15 days',
    'PROCESSING',
    148.0000,
    ROUND(148.0000 * 0.19, 4),
    CASE
        WHEN (SELECT user_tier FROM app_users WHERE user_id = 1002) = 'PLATINUM' THEN ROUND(148.0000 * 0.10, 4)
        WHEN (SELECT user_tier FROM app_users WHERE user_id = 1002) = 'GOLD' THEN ROUND(148.0000 * 0.05, 4)
        ELSE 0.0000
    END,
    ROUND((148.0000 + (148.0000 * 0.19)) - (CASE WHEN (SELECT user_tier FROM app_users WHERE user_id = 1002) = 'PLATINUM' THEN ROUND(148.0000 * 0.10, 4) WHEN (SELECT user_tier FROM app_users WHERE user_id = 1002) = 'GOLD' THEN ROUND(148.0000 * 0.05, 4) ELSE 0.0000 END), 4),
    '789 Residential Way, Apt 3B, Suburbia, NJ 07001',
    '789 Residential Way, Apt 3B, Suburbia, NJ 07001'
);

INSERT INTO order_items (
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price, 
    item_discount, 
    item_tax, 
    total_price
) VALUES (
    9001,
    8001,
    2001,
    1,
    (SELECT retail_price FROM products WHERE product_id = 2001),
    ROUND((SELECT retail_price FROM products WHERE product_id = 2001) * 0.10, 4),
    ROUND(((SELECT retail_price FROM products WHERE product_id = 2001) - ((SELECT retail_price FROM products WHERE product_id = 2001) * 0.10)) * 0.19, 4),
    ROUND(((SELECT retail_price FROM products WHERE product_id = 2001) - ((SELECT retail_price FROM products WHERE product_id = 2001) * 0.10)) * 1.19, 4)
);

INSERT INTO order_items (
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price, 
    item_discount, 
    item_tax, 
    total_price
) VALUES (
    9002,
    8002,
    2003,
    1,
    (SELECT retail_price FROM products WHERE product_id = 2003),
    0.0000,
    ROUND((SELECT retail_price FROM products WHERE product_id = 2003) * 0.19, 4),
    ROUND((SELECT retail_price FROM products WHERE product_id = 2003) * 1.19, 4)
);

INSERT INTO audit_logs (
    log_id, 
    table_name, 
    operation, 
    record_id, 
    performed_by, 
    old_values, 
    new_values, 
    logged_at
) VALUES (
    70001,
    'app_users',
    'INSERT',
    1001,
    'SYSTEM_MIGRATION',
    NULL,
    '{"user_id": 1001, "username": "alice_smith", "email": "alice.smith@enterprise-platform.org", "is_active": true}',
    NOW()
);

INSERT INTO audit_logs (
    log_id, 
    table_name, 
    operation, 
    record_id, 
    performed_by, 
    old_values, 
    new_values, 
    logged_at
) VALUES (
    70002,
    'products',
    'INSERT',
    2001,
    'SYSTEM_MIGRATION',
    NULL,
    '{"product_id": 2001, "sku": "SKU-QNTM-X1-501-A", "retail_price": 220.0650}',
    NOW()
);

REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT ON TABLE app_users TO migration_readonly;
GRANT SELECT ON TABLE categories TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_readwrite;