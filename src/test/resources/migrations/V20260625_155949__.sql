CREATE SCHEMA app;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporter LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
ALTER SCHEMA app OWNER TO app_admin;
CREATE TABLE app.users (
  id BIGSERIAL PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
ALTER TABLE app.users OWNER TO app_admin;
CREATE TABLE app.roles (
  id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE
);
ALTER TABLE app.roles OWNER TO app_admin;
CREATE TABLE app.user_roles (
  user_id BIGINT NOT NULL,
  role_id INT NOT NULL,
  assigned_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
  PRIMARY KEY(user_id, role_id),
  FOREIGN KEY(user_id) REFERENCES app.users(id) ON DELETE CASCADE,
  FOREIGN KEY(role_id) REFERENCES app.roles(id) ON DELETE CASCADE
);
ALTER TABLE app.user_roles OWNER TO app_admin;
CREATE TABLE app.permissions (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);
ALTER TABLE app.permissions OWNER TO app_admin;
CREATE TABLE app.role_permissions (
  role_id INT NOT NULL,
  permission_id INT NOT NULL,
  granted_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
  PRIMARY KEY(role_id, permission_id),
  FOREIGN KEY(role_id) REFERENCES app.roles(id) ON DELETE CASCADE,
  FOREIGN KEY(permission_id) REFERENCES app.permissions(id) ON DELETE CASCADE
);
ALTER TABLE app.role_permissions OWNER TO app_admin;
CREATE TABLE app.products (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
ALTER TABLE app.products OWNER TO app_admin;
CREATE TABLE app.orders (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
  FOREIGN KEY(user_id) REFERENCES app.users(id)
);
ALTER TABLE app.orders OWNER TO app_admin;
CREATE TABLE app.order_items (
  order_id BIGINT NOT NULL,
  product_id BIGINT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
  PRIMARY KEY(order_id, product_id),
  FOREIGN KEY(order_id) REFERENCES app.orders(id) ON DELETE CASCADE,
  FOREIGN KEY(product_id) REFERENCES app.products(id) ON DELETE CASCADE
);
ALTER TABLE app.order_items OWNER TO app_admin;
GRANT USAGE ON SCHEMA app TO app_admin, app_user, app_reporter;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reporter;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app TO app_reporter;