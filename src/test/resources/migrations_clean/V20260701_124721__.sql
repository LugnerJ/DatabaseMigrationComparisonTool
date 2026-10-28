CREATE ROLE supply_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE supply_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA supply AUTHORIZATION supply_admin;
CREATE TABLE supply.products ( id serial PRIMARY KEY, sku text NOT NULL UNIQUE, name text NOT NULL, description text, weight numeric(12,3) NOT NULL DEFAULT 0, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE supply.warehouses ( id serial PRIMARY KEY, name text NOT NULL UNIQUE, location text NOT NULL, capacity integer NOT NULL CHECK (capacity > 0), is_active boolean NOT NULL DEFAULT true, created_by text NOT NULL, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE supply.stock_levels ( product_id integer NOT NULL REFERENCES supply.products(id) ON DELETE CASCADE, warehouse_id integer NOT NULL REFERENCES supply.warehouses(id) ON DELETE CASCADE, quantity integer NOT NULL DEFAULT 0, last_audit timestamptz NOT NULL DEFAULT now(), PRIMARY KEY (product_id, warehouse_id));
CREATE TABLE supply.shipments ( id serial PRIMARY KEY, warehouse_id integer NOT NULL REFERENCES supply.warehouses(id) ON DELETE CASCADE, shipped_at timestamptz NOT NULL DEFAULT now(), status text NOT NULL CHECK (status IN ('pending','in_transit','delivered','cancelled')), approved_by text, notes text);
CREATE TABLE supply.shipment_items ( shipment_id integer NOT NULL REFERENCES supply.shipments(id) ON DELETE CASCADE, product_id integer NOT NULL REFERENCES supply.products(id) ON DELETE CASCADE, quantity integer NOT NULL DEFAULT 1 CHECK (quantity > 0), unit_weight numeric(12,4) NOT NULL DEFAULT 0, PRIMARY KEY (shipment_id, product_id));
CREATE TABLE supply.inventory_audits ( audit_id serial PRIMARY KEY, warehouse_id integer NOT NULL REFERENCES supply.warehouses(id) ON DELETE CASCADE, audit_date date NOT NULL, audited_by text NOT NULL, discrepancies json NOT NULL DEFAULT '{}'::json, notes text, created_at timestamptz NOT NULL DEFAULT now());
CREATE INDEX idx_stock_levels_quantity ON supply.stock_levels (warehouse_id, quantity);
CREATE INDEX idx_shipments_status ON supply.shipments (status);
GRANT USAGE ON SCHEMA supply TO supply_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA supply TO supply_admin;
GRANT USAGE ON SCHEMA supply TO supply_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA supply TO supply_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA supply TO supply_analyst