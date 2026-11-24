DROP SCHEMA IF EXISTS ecommerce CASCADE;
DROP USER IF EXISTS admin_user, app_user, audit_user;
CREATE SCHEMA ecommerce;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE ecommerce.app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    hashed_password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    role VARCHAR(20) NOT NULL DEFAULT 'user' CHECK (role IN ('admin','user','guest'))
);
CREATE TABLE ecommerce.categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES ecommerce.categories(category_id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    sku VARCHAR(50) NOT NULL UNIQUE,
    metadata JSON,
    version INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.tags (
    tag_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE ecommerce.product_tags (
    product_id INTEGER NOT NULL REFERENCES ecommerce.products(product_id) ON DELETE CASCADE,
    tag_id INTEGER NOT NULL REFERENCES ecommerce.tags(tag_id) ON DELETE CASCADE,
    added_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    PRIMARY KEY (product_id, tag_id)
);
CREATE TABLE ecommerce.addresses (
    address_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES ecommerce.app_users(id) ON DELETE CASCADE,
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL DEFAULT 'USA',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES ecommerce.app_users(id) ON DELETE CASCADE,
    shipping_address_id INTEGER NOT NULL REFERENCES ecommerce.addresses(address_id) ON DELETE CASCADE,
    billing_address_id INTEGER NOT NULL REFERENCES ecommerce.addresses(address_id) ON DELETE CASCADE,
    order_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (order_status IN ('pending','processing','completed','cancelled')),
    total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES ecommerce.orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES ecommerce.products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE ecommerce.user_preferences (
    preference_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES ecommerce.app_users(id) ON DELETE CASCADE,
    preference_key VARCHAR(100) NOT NULL,
    preference_value TEXT,
    is_public BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (user_id, preference_key)
);
CREATE TABLE ecommerce.audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(50) NOT NULL,
    entity_id INTEGER NOT NULL,
    action VARCHAR(50) NOT NULL,
    changed_data JSON,
    performed_by VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE ecommerce.shipping_providers (
    provider_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    contact_info JSON,
    active BOOLEAN NOT NULL DEFAULT TRUE
);
CREATE TABLE ecommerce.shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES ecommerce.orders(order_id) ON DELETE CASCADE,
    provider_id INTEGER NOT NULL REFERENCES ecommerce.shipping_providers(provider_id),
    tracking_number VARCHAR(100) UNIQUE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE ecommerce.product_history (
    history_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES ecommerce.products(product_id) ON DELETE CASCADE,
    changed_by VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    old_price NUMERIC(12,2),
    new_price NUMERIC(12,2)
);
CREATE TABLE ecommerce.system_events (
    event_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50) NOT NULL,
    payload JSON NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    processed BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE SEQUENCE ecommerce.invoice_seq START 1000 INCREMENT 1 MINVALUE 1000;
CREATE TABLE ecommerce.invoices (
    invoice_id INTEGER NOT NULL DEFAULT nextval('ecommerce.invoice_seq'),
    order_id INTEGER NOT NULL REFERENCES ecommerce.orders(order_id) ON DELETE CASCADE,
    amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),
    issued_at DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    PRIMARY KEY (invoice_id)
);
CREATE TABLE ecommerce.roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE ecommerce.permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE ecommerce.role_permissions (
    role_id INTEGER NOT NULL REFERENCES ecommerce.roles(role_id) ON DELETE CASCADE,
    permission_id INTEGER NOT NULL REFERENCES ecommerce.permissions(permission_id) ON DELETE CASCADE,
    granted_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
    PRIMARY KEY (role_id, permission_id)
);
INSERT INTO ecommerce.roles (role_name, description) VALUES
    ('admin','Administrator with full access'),
    ('user','Standard user with default privileges'),
    ('guest','Guest user with read-only access')
ON CONFLICT (role_name) DO NOTHING;
INSERT INTO ecommerce.permissions (permission_name, description) VALUES
    ('read','Read access'),
    ('write','Write access'),
    ('delete','Delete access'),
    ('audit','Access to audit logs')
ON CONFLICT (permission_name) DO NOTHING;
INSERT INTO ecommerce.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
  FROM ecommerce.roles r
  JOIN ecommerce.permissions p ON (
      (r.role_name = 'admin' AND p.permission_name IN ('read','write','delete','audit'))
   OR (r.role_name = 'user' AND p.permission_name IN ('read','write'))
   OR (r.role_name = 'guest' AND p.permission_name = 'read')
)
ON CONFLICT DO NOTHING;
GRANT USAGE ON SCHEMA ecommerce TO admin_user, app_user, audit_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA ecommerce TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA ecommerce TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA ecommerce TO audit_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA ecommerce TO admin_user, app_user;
-- End of ecommerce schema migration