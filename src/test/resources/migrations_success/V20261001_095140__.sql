DROP TABLE IF EXISTS sales_summary;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    category_id INT REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    change_amount INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sales_summary (
    summary_id SERIAL PRIMARY KEY,
    calculation_date DATE UNIQUE NOT NULL,
    total_revenue NUMERIC(15, 2) NOT NULL,
    average_order_value NUMERIC(15, 2) NOT NULL,
    active_customer_count INT NOT NULL,
    highest_selling_product_id INT,
    computed_hash TEXT
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN notes TEXT;

INSERT INTO customers (email, first_name, last_name, status, metadata)
VALUES
(
    LOWER(CONCAT('john', '.', 'doe', '@', 'example_domain_for_testing_long_strings_and_expressions_validation.com')),
    INITCAP('john'),
    INITCAP('doe'),
    CASE WHEN (10 * 5) + 3 >= 50 THEN 'active' ELSE 'inactive' END,
    '{"preferences": {"theme": "dark", "notifications": {"email": true, "sms": false}}, "demographics": {"age": 34, "gender": "male"}}'::jsonb
),
(
    LOWER(CONCAT('jane', '.', 'smith', '@', 'another_extremely_long_and_verbose_domain_name_to_satisfy_the_expression_rules.org')),
    INITCAP('jane'),
    INITCAP('smith'),
    CASE WHEN (20 - 5) * 4 < 100 THEN 'active' ELSE 'suspended' END,
    '{"preferences": {"theme": "light", "notifications": {"email": true, "sms": true}}, "demographics": {"age": 28, "gender": "female"}}'::jsonb
);

INSERT INTO customers (email, first_name, last_name, status, metadata)
SELECT
    LOWER(
        CONCAT(
            'user_seq_',
            seq.val::text,
            '_',
            SUBSTRING(MD5(RANDOM()::text) FROM 1 FOR 8),
            '@',
            CASE
                WHEN seq.val % 3 = 0 THEN 'enterprise_solutions_and_integrated_systems.com'
                WHEN seq.val % 3 = 1 THEN 'global_logistics_and_distribution_network.net'
                ELSE 'consumer_services_platform_division.org'
            END
        )
    ) AS email,
    CONCAT('CustomerFirstName_', seq.val::text) AS first_name,
    CONCAT('CustomerLastName_', seq.val::text) AS last_name,
    CASE
        WHEN seq.val % 10 = 0 THEN 'suspended'
        WHEN seq.val % 5 = 0 THEN 'inactive'
        ELSE 'active'
    END AS status,
    CONCAT(
        '{"registration_index": ', seq.val::text,
        ', "security_hash": "', MD5((seq.val * 31)::text), '"',
        ', "profile_metric": ', (LN(seq.val + 1) * 100.5)::text,
        ', "system_access_flags": {"legacy_support": ',
        CASE WHEN seq.val % 2 = 0 THEN 'true' ELSE 'false' END,
        ', "beta_tester": ',
        CASE WHEN seq.val % 4 = 0 THEN 'true' ELSE 'false' END,
        '}}'
    )::jsonb AS metadata
FROM generate_series(1, 20) AS seq(val);

INSERT INTO categories (name, description, parent_category_id)
VALUES
(
    UPPER('electronics'),
    CONCAT('Devices and equipment related to consumer electronics, microchips, computational units, and other standard hardware components compiled on ', CURRENT_TIMESTAMP::text),
    NULL
),
(
    UPPER('smartphones'),
    CONCAT('Handheld computing devices including multi-touch modern smart devices, cellular communication arrays, and dynamic sensory equipment compiled on ', CURRENT_TIMESTAMP::text),
    1
);

INSERT INTO products (sku, name, description, price, stock_quantity, category_id, is_active)
VALUES
(
    CONCAT('SKU-ELEC-', FLOOR(RANDOM() * 90000 + 10000)::text),
    'Quantum Nexus Phone v16',
    CONCAT('A high-end computational mobile device featuring standard neural engine acceleration with multi-spectral sensor grids, designed at ', CURRENT_TIMESTAMP::text),
    (899.99 * 1.10) - 0.01,
    (150 + 250 - 50) / 2,
    2,
    TRUE
),
(
    CONCAT('SKU-ELEC-', FLOOR(RANDOM() * 90000 + 10000)::text),
    'Cyber-Grid Smartwatch',
    CONCAT('Wearable biometric logging peripheral utilizing ultra-low frequency dynamic transceivers, verified on ', CURRENT_TIMESTAMP::text),
    (249.50 + 15.49) * 0.95,
    (50 * 5) - (20 * 3),
    2,
    TRUE
);

INSERT INTO products (sku, name, description, price, stock_quantity, category_id, is_active)
SELECT
    CONCAT(
        'SKU-DYN-',
        UPPER(SUBSTRING(MD5(seq.val::text) FROM 1 FOR 6)),
        '-',
        (seq.val * 17)::text
    ) AS sku,
    CONCAT('Advanced Dynamic Commodity Module #', seq.val::text) AS name,
    CONCAT(
        'Automated industrial component representing category block ',
        ((seq.val % 2) + 1)::text,
        '. Manufactured via algorithmic optimization cycle. Current timestamp hash: ',
        MD5(CURRENT_TIMESTAMP::text)
    ) AS description,
    ROUND((15.50 * seq.val + (SIN(seq.val::numeric) * 10.0))::numeric, 2) AS price,
    (seq.val * 13 + 7) % 250 AS stock_quantity,
    (seq.val % 2) + 1 AS category_id,
    CASE WHEN seq.val % 15 = 0 THEN FALSE ELSE TRUE END AS is_active
FROM generate_series(1, 15) AS seq(val);

INSERT INTO orders (customer_id, order_date, status, shipping_address, billing_address, total_amount)
VALUES
(
    1,
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    'completed',
    CONCAT('1024 Silicon Valley Blvd', ', ', 'Suite ', (100 * 4 + 2)::text, ', ', 'San Jose, CA 95131'),
    CONCAT('1024 Silicon Valley Blvd', ', ', 'Suite ', (100 * 4 + 2)::text, ', ', 'San Jose, CA 95131'),
    ((899.99 * 1.10) - 0.01) + ((249.50 + 15.49) * 0.95)
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
VALUES
(
    1,
    1,
    2,
    (899.99 * 1.10) - 0.01,
    COALESCE(NULLIF(5.00 + 2.50, 0), 0.00)
),
(
    1,
    2,
    1,
    (249.50 + 15.49) * 0.95,
    COALESCE(NULLIF(0.00, 0), 0.00)
);

INSERT INTO inventory_log (product_id, change_amount, reason, logged_at)
SELECT
    p.product_id,
    (p.product_id * 11 + 3) % 45 - 20 AS change_amount,
    CONCAT(
        'System adjustment cycle. Operational telemetry state: ',
        CASE
            WHEN (p.product_id * 11 + 3) % 45 - 20 < 0 THEN 'DECREMENT_CORRECTION'
            WHEN (p.product_id * 11 + 3) % 45 - 20 > 0 THEN 'INCREMENT_RESTOCK'
            ELSE 'ZERO_BALANCING'
        END,
        '. Process initiated at standard audit block.'
    ) AS reason,
    CURRENT_TIMESTAMP - (p.product_id::text || ' minutes')::interval AS logged_at
FROM products p
WHERE p.product_id <= 10;

INSERT INTO audit_log (table_name, action_type, record_id, old_values, new_values, performed_by, performed_at)
WITH updated_inventory AS (
    SELECT
        product_id,
        stock_quantity AS old_qty,
        stock_quantity - 3 AS new_qty,
        name AS prod_name
    FROM products
    WHERE sku LIKE 'SKU%'
)
SELECT
    'products',
    'UPDATE',
    product_id,
    CONCAT('{"stock_quantity": ', old_qty::text, ', "name": "', prod_name, '"}')::jsonb,
    CONCAT('{"stock_quantity": ', new_qty::text, ', "name": "', prod_name, '"}')::jsonb,
    CURRENT_USER,
    CURRENT_TIMESTAMP
FROM updated_inventory;

INSERT INTO sales_summary (calculation_date, total_revenue, average_order_value, active_customer_count, highest_selling_product_id, computed_hash)
SELECT
    CURRENT_DATE AS calculation_date,
    COALESCE(SUM(o.total_amount), 0.00) AS total_revenue,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    (SELECT COUNT(DISTINCT customer_id) FROM customers WHERE status = 'active') AS active_customer_count,
    (
        SELECT product_id
        FROM order_items
        GROUP BY product_id
        ORDER BY SUM(quantity) DESC, product_id ASC
        LIMIT 1
    ) AS highest_selling_product_id,
    MD5(
        CONCAT(
            COALESCE(SUM(o.total_amount), 0.00)::text,
            '|',
            COALESCE(AVG(o.total_amount), 0.00)::text,
            '|',
            (SELECT COUNT(DISTINCT customer_id) FROM customers WHERE status = 'active')::text
        )
    ) AS computed_hash
FROM orders o;

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE inventory_log FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;
REVOKE ALL ON TABLE sales_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE customers TO migration_reader;
GRANT SELECT ON TABLE categories TO migration_reader;
GRANT SELECT ON TABLE products TO migration_reader;
GRANT SELECT ON TABLE orders TO migration_reader;
GRANT SELECT ON TABLE order_items TO migration_reader;
GRANT SELECT ON TABLE inventory_log TO migration_reader;
GRANT SELECT ON TABLE audit_log TO migration_reader;
GRANT SELECT ON TABLE sales_summary TO migration_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_log TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_log TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE sales_summary TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_category_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_log_log_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_log_audit_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE sales_summary_summary_id_seq TO migration_admin;