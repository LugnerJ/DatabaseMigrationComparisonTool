DROP TABLE IF EXISTS public.order_items CASCADE;
DROP TABLE IF EXISTS public.orders CASCADE;
DROP TABLE IF EXISTS public.products CASCADE;
DROP TABLE IF EXISTS public.categories CASCADE;
DROP TABLE IF EXISTS public.customers CASCADE;
DROP TABLE IF EXISTS public.inventory_logs CASCADE;
DROP TABLE IF EXISTS public.product_reviews CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT category_name_length CHECK (CHAR_LENGTH(TRIM(category_name)) >= 2)
);

CREATE TABLE public.customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20),
  country VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT email_format CHECK (email LIKE '%@%.%'),
  CONSTRAINT name_not_empty CHECK (CHAR_LENGTH(TRIM(first_name)) > 0 AND CHAR_LENGTH(TRIM(last_name)) > 0)
);

CREATE TABLE public.products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  description TEXT,
  price NUMERIC(12, 2) NOT NULL,
  stock_quantity INTEGER NOT NULL DEFAULT 0,
  category_id INTEGER NOT NULL REFERENCES public.categories(category_id),
  sku VARCHAR(100) UNIQUE,
  manufacturer VARCHAR(200),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  CONSTRAINT price_positive CHECK (price > 0),
  CONSTRAINT stock_non_negative CHECK (stock_quantity >= 0),
  CONSTRAINT product_name_length CHECK (CHAR_LENGTH(TRIM(product_name)) >= 3)
);

CREATE TABLE public.orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES public.customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  total_amount NUMERIC(12, 2) NOT NULL,
  order_status VARCHAR(50) DEFAULT 'PENDING',
  shipping_address TEXT,
  payment_method VARCHAR(100),
  estimated_delivery_date DATE,
  actual_delivery_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT total_amount_non_negative CHECK (total_amount >= 0),
  CONSTRAINT valid_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED'))
);

CREATE TABLE public.order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES public.orders(order_id),
  product_id INTEGER NOT NULL REFERENCES public.products(product_id),
  quantity INTEGER NOT NULL,
  unit_price NUMERIC(12, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT quantity_positive CHECK (quantity > 0),
  CONSTRAINT unit_price_positive CHECK (unit_price > 0),
  CONSTRAINT discount_valid CHECK (discount_percentage >= 0 AND discount_percentage <= 100)
);

CREATE TABLE public.inventory_logs (
  log_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES public.products(product_id),
  previous_quantity INTEGER NOT NULL,
  new_quantity INTEGER NOT NULL,
  change_reason VARCHAR(255),
  log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT quantity_change_recorded CHECK (previous_quantity >= 0 AND new_quantity >= 0)
);

CREATE TABLE public.product_reviews (
  review_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES public.products(product_id),
  customer_id INTEGER NOT NULL REFERENCES public.customers(customer_id),
  rating INTEGER NOT NULL,
  review_text TEXT,
  is_verified_purchase BOOLEAN DEFAULT FALSE,
  helpful_count INTEGER DEFAULT 0,
  review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT rating_valid CHECK (rating >= 1 AND rating <= 5),
  CONSTRAINT helpful_count_non_negative CHECK (helpful_count >= 0)
);

CREATE INDEX idx_orders_customer_id ON public.orders(customer_id);
CREATE INDEX idx_orders_order_date ON public.orders(order_date);
CREATE INDEX idx_orders_status ON public.orders(order_status);
CREATE INDEX idx_order_items_order_id ON public.order_items(order_id);
CREATE INDEX idx_order_items_product_id ON public.order_items(product_id);
CREATE INDEX idx_products_category_id ON public.products(category_id);
CREATE INDEX idx_products_is_active ON public.products(is_active);
CREATE INDEX idx_inventory_logs_product_id ON public.inventory_logs(product_id);
CREATE INDEX idx_inventory_logs_timestamp ON public.inventory_logs(log_timestamp);
CREATE INDEX idx_product_reviews_product_id ON public.product_reviews(product_id);
CREATE INDEX idx_product_reviews_customer_id ON public.product_reviews(customer_id);
CREATE INDEX idx_product_reviews_rating ON public.product_reviews(rating);
CREATE INDEX idx_customers_email ON public.customers(email);

GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.inventory_logs TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.product_reviews TO app_user;

GRANT SELECT ON TABLE public.categories TO readonly_user;
GRANT SELECT ON TABLE public.customers TO readonly_user;
GRANT SELECT ON TABLE public.products TO readonly_user;
GRANT SELECT ON TABLE public.orders TO readonly_user;
GRANT SELECT ON TABLE public.order_items TO readonly_user;
GRANT SELECT ON TABLE public.inventory_logs TO readonly_user;
GRANT SELECT ON TABLE public.product_reviews TO readonly_user;

GRANT ALL PRIVILEGES ON TABLE public.categories TO admin_user;
GRANT ALL PRIVILEGES ON TABLE public.customers TO admin_user;
GRANT ALL PRIVILEGES ON TABLE public.products TO admin_user;
GRANT ALL PRIVILEGES ON TABLE public.orders TO admin_user;
GRANT ALL PRIVILEGES ON TABLE public.order_items TO admin_user;
GRANT ALL PRIVILEGES ON TABLE public.inventory_logs TO admin_user;
GRANT ALL PRIVILEGES ON TABLE public.product_reviews TO admin_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE public.categories OWNER TO admin_user;
ALTER TABLE public.customers OWNER TO admin_user;
ALTER TABLE public.products OWNER TO admin_user;
ALTER TABLE public.orders OWNER TO admin_user;
ALTER TABLE public.order_items OWNER TO admin_user;
ALTER TABLE public.inventory_logs OWNER TO admin_user;
ALTER TABLE public.product_reviews OWNER TO admin_user;