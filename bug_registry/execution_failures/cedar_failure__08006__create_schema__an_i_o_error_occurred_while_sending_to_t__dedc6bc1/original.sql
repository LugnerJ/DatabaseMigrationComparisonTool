CREATE SCHEMA app;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app.users (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  username varchar(100) NOT NULL UNIQUE,
  email varchar(255) NOT NULL UNIQUE,
  password_hash varchar(255) NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.roles (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name varchar(50) NOT NULL UNIQUE
);
CREATE TABLE app.user_roles (
  user_id integer NOT NULL,
  role_id integer NOT NULL,
  assigned_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, role_id),
  FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE CASCADE,
  FOREIGN KEY (role_id) REFERENCES app.roles(id) ON DELETE CASCADE
);
CREATE TABLE app.products (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name varchar(100) NOT NULL,
  description text,
  price numeric(10,2) NOT NULL CHECK (price >= 0),
  created_by integer NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (created_by) REFERENCES app.users(id) ON DELETE RESTRICT
);
CREATE TABLE app.orders (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id integer NOT NULL,
  order_date date NOT NULL DEFAULT CURRENT_DATE,
  total_amount numeric(12,2) NOT NULL CHECK (total_amount >= 0),
  FOREIGN KEY (user_id) REFERENCES app.users(id) ON DELETE RESTRICT
);
CREATE TABLE app.order_items (
  order_id integer NOT NULL,
  product_id integer NOT NULL,
  quantity integer NOT NULL CHECK (quantity > 0),
  unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES app.orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES app.products(id) ON DELETE RESTRICT
);
CREATE TABLE app.audit_logs (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  entity varchar(50) NOT NULL,
  action varchar(50) NOT NULL,
  entity_id integer NOT NULL,
  changed_data json,
  changed_by integer,
  changed_at timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (changed_by) REFERENCES app.users(id) ON DELETE RESTRICT
);
CREATE INDEX idx_order_items_product_id ON app.order_items(product_id);
CREATE INDEX idx_orders_user_id ON app.orders(user_id);
CREATE INDEX idx_products_created_by ON app.products(created_by);
CREATE INDEX idx_audit_logs_entity_id ON app.audit_logs(entity, entity_id);
GRANT USAGE ON SCHEMA app TO app_admin, app_manager, app_user, app_viewer;
GRANT CREATE ON SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_admin;
GRANT SELECT ON app.users TO app_manager;
GRANT SELECT ON app.roles TO app_manager;
GRANT SELECT ON app.user_roles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON app.products TO app_manager;
GRANT SELECT, INSERT, UPDATE ON app.orders TO app_manager;
GRANT SELECT, INSERT, UPDATE ON app.order_items TO app_manager;
GRANT SELECT, INSERT, UPDATE ON app.audit_logs TO app_manager;
GRANT SELECT ON app.products TO app_user;
GRANT SELECT, INSERT ON app.orders TO app_user;
GRANT SELECT, INSERT ON app.order_items TO app_user;
GRANT SELECT ON app.products TO app_viewer;
GRANT SELECT ON app.orders TO app_viewer;
GRANT SELECT ON app.order_items TO app_viewer;
GRANT SELECT ON app.audit_logs TO app_viewer;