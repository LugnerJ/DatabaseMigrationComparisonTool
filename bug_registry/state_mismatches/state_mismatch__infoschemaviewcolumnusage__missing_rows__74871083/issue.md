# information_schema.view_column_usage omits order_item_id referenced in COUNT() in view

After creating droppable_sales_report_view, which uses COUNT(oi.order_item_id), CedarDB's information_schema.view_column_usage lacks the row (public, droppable_sales_report_view, public, droppable_order_items, order_item_id) that PostgreSQL 16 reports. The other referenced columns are listed correctly, so the column dependency tracking appears to skip columns used only as COUNT() arguments.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE droppable_customers (
    customer_id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255)
);
CREATE TABLE droppable_orders (
    order_id SERIAL,
    customer_id INTEGER,
    order_date TIMESTAMP WITH TIME ZONE,
    shipping_cost NUMERIC(10, 2),
    total_amount NUMERIC(12, 2)
);
CREATE TABLE droppable_order_items (
    order_item_id SERIAL,
    order_id INTEGER,
    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2),
    tax_rate NUMERIC(5, 4)
);
CREATE OR REPLACE VIEW droppable_sales_report_view AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email AS customer_email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_purchased,
    SUM(oi.quantity * oi.unit_price) AS gross_sales_amount,
    SUM(oi.quantity * oi.discount_amount) AS total_discounts_applied,
    SUM((oi.quantity * (oi.unit_price - oi.discount_amount)) * oi.tax_rate) AS total_tax_collected,
    SUM((oi.quantity * (oi.unit_price - oi.discount_amount)) * (1.0000 + oi.tax_rate)) + SUM(DISTINCT o.shipping_cost) AS net_sales_including_shipping,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.order_date) AS most_recent_purchase_date
FROM droppable_customers c
JOIN droppable_orders o ON c.customer_id = o.customer_id
JOIN droppable_order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
infoSchemaViewColumnUsage: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {view_schema=public, view_name=droppable_sales_report_view, table_schema=public, table_name=droppable_order_items, column_name=order_item_id}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|infoSchemaViewColumnUsage|MISSING_ROWS|`
- Bug id: `state_mismatch__infoschemaviewcolumnusage__missing_rows__74871083`
- Hit by 16 generated migration(s)
- Triage (llm): CedarDB does populate information_schema.view_column_usage for this view, but omits one column, order_item_id, that the view references inside COUNT(oi.order_item_id). This is a partial, wrong catalog result for a supported feature, not an unsupported one.

</details>

<!-- bug-signature: state_mismatch__infoschemaviewcolumnusage__missing_rows__74871083 -->
