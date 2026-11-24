DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipping_methods;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    region VARCHAR(100)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    capacity INT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    supplier_id INT REFERENCES suppliers(supplier_id),
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2),
    stock_quantity INT DEFAULT 0
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    price_at_purchase NUMERIC(12, 2)
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON payments TO app_user;

GRANT SELECT ON categories TO auditor_user;
GRANT SELECT ON products TO auditor_user;
GRANT SELECT ON customers TO auditor_user;
GRANT SELECT ON orders TO auditor_user;
GRANT SELECT ON order_items TO auditor_user;
GRANT SELECT ON payments TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Educational and entertainment');
INSERT INTO suppliers (supplier_name, contact_email) VALUES ('Global Tech', 'contact@globaltech.com');
INSERT INTO warehouses (location_name, capacity) VALUES ('North Hub', 5000);
INSERT INTO products (category_id, supplier_id, product_name, unit_price, stock_quantity) VALUES (1, 1, 'Laptop', 1200.00, 50);
INSERT INTO products (category_id, supplier_id, product_name, unit_price, stock_quantity) VALUES (1, 1, 'Mouse', 25.00, 200);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO orders (customer_id, status) VALUES (1, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 1200.00);
INSERT INTO payments (order_id, payment_method, amount) VALUES (1, 'Credit Card', 1200.00);
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'INSERT', 'New order created for user 1');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Stock updated for product 1');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'INSERT', 'New customer john.doe@example.com registered');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'INSERT', 'Payment recorded for order 1');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'INSERT', 'Category Electronics added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'INSERT', 'Category Books added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'INSERT', 'Supplier Global Tech added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'INSERT', 'Warehouse North Hub added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Order status changed to completed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'INSERT', 'Item added to order 1');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Payment status verified');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'INSERT', 'New product Mouse added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'INSERT', 'New product Laptop added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Customer profile updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Supplier contact info updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Warehouse capacity adjusted');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Item quantity modified');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'DELETE', 'Order cancelled');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'DELETE', 'Payment voided');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'DELETE', 'Product discontinued');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'DELETE', 'Category removed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'DELETE', 'Supplier contract terminated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'DELETE', 'Warehouse closed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'DELETE', 'Customer account deleted');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'DELETE', 'Order item removed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'INSERT', 'System generated order');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'INSERT', 'System generated payment');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'System bulk pricing update');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Category hierarchy reindexed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Supplier audit compliance confirmed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Warehouse inventory scan performed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Customer privacy preference updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Item discount applied');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Shipping address validated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Transaction gateway sync success');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Tagging metadata refreshed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'SEO description updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Rating updated by system');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Stock movement recorded');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Email verification flag set');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Return status flagged');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Invoicing triggered');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Partial refund initiated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Image assets refreshed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Slug regeneration complete');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Contact person updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Safety inspection passed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Loyalty points added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Exchange request processed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Tracking number assigned');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Authorization code captured');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Related product links updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Parent ID reassigned');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Bank account verified');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Zone allocation optimized');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Newsletter subscription toggled');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Warranty period extended');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Tax calculation applied');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Payment retry logic failed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Bulk export processed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Menu visibility set');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Contract renewal date set');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Temperature alert cleared');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Blocked status removed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Gift wrap enabled');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Delivery confirmation received');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Currency conversion complete');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Weight units updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Locale translation added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Region routing added');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Automation workflow triggered');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Security alert sent');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Bundled SKU processed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Cancellation window closed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Refund settled');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Inventory levels normalized');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Access level restricted');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Supplier rating threshold checked');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Maintenance schedule published');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'User avatar uploaded');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Customization text saved');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Feedback score recorded');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Transaction dispute resolved');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Review score updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Display order sorted');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Lead time updated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Security protocol enabled');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'Password hash re-encoded');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Component assembly verified');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Post-purchase sequence activated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Transaction fee calculated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Supply chain origin mapped');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('categories', 'UPDATE', 'Category cache cleared');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('suppliers', 'UPDATE', 'Risk assessment performed');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('warehouses', 'UPDATE', 'Inventory sync verified');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('customers', 'UPDATE', 'User session terminated');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('order_items', 'UPDATE', 'Item serialization logged');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('orders', 'UPDATE', 'Analytics flag set');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('payments', 'UPDATE', 'Gateway response logged');
INSERT INTO audit_logs (table_name, action_type, details) VALUES ('products', 'UPDATE', 'Stock replenishment alert sent')