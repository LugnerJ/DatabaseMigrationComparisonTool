# CASE WHEN returning TRUE/FALSE stores wrong boolean values in INSERT ... SELECT

In an INSERT ... SELECT into products, `CASE WHEN (s.supplier_id + c.category_id + p_idx) % 13 = 0 THEN TRUE ELSE FALSE END` stores the wrong boolean in 48 of 360 rows: PostgreSQL gives t where CedarDB gives f and the reverse. The product names match across both systems, so the same row gets a different discontinued value. Reproduce by comparing products.discontinued against the expression recomputed in a SELECT.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE suppliers (
    supplier_id SERIAL,
    company_name VARCHAR(255),
    contact_name VARCHAR(255),
    phone VARCHAR(50),
    email VARCHAR(255),
    address TEXT
);
CREATE TABLE categories (
    category_id SERIAL,
    category_name VARCHAR(100),
    description TEXT,
    active BOOLEAN
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255),
    supplier_id INT,
    category_id INT,
    unit_price NUMERIC(12, 2),
    units_in_stock INT,
    reorder_level INT,
    discontinued BOOLEAN,
    details JSON
);
ALTER TABLE products ADD COLUMN sku_code VARCHAR(100);
INSERT INTO suppliers (company_name, contact_name, phone, email, address)
SELECT
    'Supplier Company ' || chr(65 + (i % 26)) || chr(97 + (i % 25)) AS company_name,
    'Rep ' || chr(65 + (i % 26)) || ' ' || chr(97 + ((i + 5) % 25)) AS contact_name,
    '+1-555-' || lpad((1000 + i * 13)::text, 4, '0') AS phone,
    'contact_' || i || '@globalstore_supplier_' || i || '.com' AS email,
    'Street ' || (i * 19) || ', Suite ' || (i + 5) || ', Industry City ' || (i * 7) AS address
FROM generate_series(1, 15) AS i;
INSERT INTO categories (category_name, description, active)
SELECT
    'Industrial Node ' || i AS category_name,
    'High reliability engineering parts and standard systems certified under dynamic spec ' || (i * 105.45) || ' for general enterprise usage.' AS description,
    (i % 5 != 0) AS active
FROM generate_series(1, 8) AS i;
INSERT INTO products (product_name, supplier_id, category_id, unit_price, units_in_stock, reorder_level, discontinued, sku_code, details)
SELECT
    'Component Cluster ' || s.supplier_id || '-' || c.category_id || '-' || p_idx AS product_name,
    s.supplier_id,
    c.category_id,
    ((15.75 * s.supplier_id) + (8.40 * c.category_id) + (p_idx * 2.35))::numeric(12,2) AS unit_price,
    ((s.supplier_id * 3) + (p_idx * 12)) AS units_in_stock,
    ((c.category_id * 2) + 5) AS reorder_level,
    CASE WHEN (s.supplier_id + c.category_id + p_idx) % 13 = 0 THEN TRUE ELSE FALSE END AS discontinued,
    'SKU-' || s.supplier_id || '-' || c.category_id || '-' || p_idx AS sku_code,
    ('{"specifications": {"vibration_rating": ' || (p_idx * 1.8) || ', "thermal_range_celsius": ' || (c.category_id * 15) || '}, "import_duty": ' || (s.supplier_id % 2 = 0)::text || '}')::json AS details
FROM suppliers s
CROSS JOIN categories c
CROSS JOIN generate_series(1, 3) p_idx;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
tableData: 0 missing in Cedar, 0 extra in Cedar, 48 with different values
  ~ [bool] in {table_schema=public, table_name=products, row_key=11, column_name=discontinued, bool=t}
      bool: postgres=t, cedar=f
  ~ [bool] in {table_schema=public, table_name=products, row_key=25, column_name=discontinued, bool=t}
      bool: postgres=t, cedar=f
  ~ [bool] in {table_schema=public, table_name=products, row_key=39, column_name=discontinued, bool=t}
      bool: postgres=t, cedar=f
  ~ [bool] in {table_schema=public, table_name=products, row_key=48, column_name=discontinued, bool=f}
      bool: postgres=f, cedar=t
  ~ [bool] in {table_schema=public, table_name=products, row_key=55, column_name=discontinued, bool=t}
      bool: postgres=t, cedar=f
  ~ [bool] in {table_schema=public, table_name=products, row_key=64, column_name=discontinued, bool=f}
      bool: postgres=f, cedar=t
  ~ [bool] in {table_schema=public, table_name=products, row_key=69, column_name=discontinued, bool=t}
      bool: postgres=t, cedar=f
  ~ [bool] in {table_schema=public, table_name=products, row_key=71, column_name=discontinued, bool=f}
      bool: postgres=f, cedar=t
  ~ [bool] in {table_schema=public, table_name=products, row_key=80, column_name=discontinued, bool=f}
      bool: postgres=f, cedar=t
  ~ [bool] in {table_schema=public, table_name=products, row_key=83, column_name=discontinued, bool=t}
      bool: postgres=t, cedar=f
  ~ ... 38 more
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|tableData|VALUE_DIFF|bool`
- Bug id: `state_mismatch__tabledata__value_diff__bool__9b284aaa`
- Hit by 7 generated migration(s)
- Triage (llm): CedarDB supports CASE expressions and boolean columns, but 48 of 360 products have a discontinued flag that differs from PostgreSQL. The product_name for each row_key matches across both systems, so the same product gets a different flag, which is a wrong-result bug rather than an unsupported feature.

</details>

<!-- bug-signature: state_mismatch__tabledata__value_diff__bool__9b284aaa -->
