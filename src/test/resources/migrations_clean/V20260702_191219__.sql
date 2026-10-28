drop schema if exists ecommerce cascade;
drop role if exists admin_user;
drop role if exists app_user;
drop role if exists analytics_user;
create role admin_user with login password 'iAmAHighlySecure!Password!1';
create role app_user with login password 'iAmAHighlySecure!Password!1';
create role analytics_user with login password 'iAmAHighlySecure!Password!1';
create schema ecommerce;
create table ecommerce.customers
(
    id serial primary key,
    first_name varchar(100) not null,
    last_name varchar(100) not null,
    email varchar(255) not null unique,
    created_at timestamp with time zone not null default now(),
    status varchar(20) not null check (status in ('active','inactive','pending'))
);
create table ecommerce.orders
(
    id serial primary key,
    customer_id integer not null references ecommerce.customers(id) on delete cascade,
    order_date date not null default current_date,
    total_amount numeric(12,2) not null check (total_amount >= 0),
    status varchar(20) not null check (status in ('pending','processing','completed','cancelled'))
);
create table ecommerce.products
(
    id serial primary key,
    name varchar(200) not null,
    sku varchar(100) not null unique,
    description text,
    price numeric(10,2) not null check (price >= 0),
    in_stock boolean not null default true
);
create table ecommerce.categories
(
    id serial primary key,
    name varchar(100) not null unique,
    description text
);
create table ecommerce.product_categories
(
    product_id integer not null references ecommerce.products(id) on delete cascade,
    category_id integer not null references ecommerce.categories(id) on delete cascade,
    primary key (product_id, category_id)
);
create table ecommerce.order_items
(
    order_id integer not null references ecommerce.orders(id) on delete cascade,
    product_id integer not null references ecommerce.products(id) on delete cascade,
    quantity integer not null check (quantity > 0),
    unit_price numeric(10,2) not null check (unit_price > 0),
    primary key (order_id, product_id)
);
create table ecommerce.shipping_addresses
(
    id serial primary key,
    customer_id integer not null references ecommerce.customers(id) on delete cascade,
    street varchar(255) not null,
    city varchar(100) not null,
    state varchar(100) not null,
    postal_code varchar(20) not null,
    country varchar(100) not null,
    is_primary boolean not null default false
);
create table ecommerce.invoices
(
    id serial primary key,
    order_id integer not null references ecommerce.orders(id) on delete cascade,
    invoice_date date not null default current_date,
    due_date date not null,
    amount_due numeric(12,2) not null check (amount_due >= 0),
    paid boolean not null default false
);
create table ecommerce.payments
(
    id serial primary key,
    invoice_id integer not null references ecommerce.invoices(id) on delete cascade,
    payment_date date not null default current_date,
    amount numeric(12,2) not null check (amount > 0),
    payment_method varchar(50) not null check (payment_method in ('credit_card','paypal','bank_transfer'))
);
create table ecommerce.audit_logs
(
    id bigserial primary key,
    event_time timestamp with time zone not null default now(),
    user_name varchar(150),
    action varchar(50) not null,
    table_name varchar(100),
    record_id text,
    change_data json not null
);
create table ecommerce.roles
(
    id serial primary key,
    name varchar(50) not null unique,
    description text
);
create table ecommerce.app_users
(
    id serial primary key,
    username varchar(50) not null unique,
    email varchar(255) not null unique,
    password_hash char(60) not null,
    created_at timestamp with time zone not null default now(),
    is_active boolean not null default true
);
create table ecommerce.user_roles
(
    user_id integer not null references ecommerce.app_users(id) on delete cascade,
    role_id integer not null references ecommerce.roles(id) on delete cascade,
    granted_at timestamp with time zone not null default now(),
    primary key (user_id, role_id)
);
create view ecommerce.customer_order_summary as
    select
        c.id as customer_id,
        c.first_name || ' ' || c.last_name as full_name,
        c.email,
        count(o.id) as total_orders,
        sum(o.total_amount) filter (where o.status = 'completed') as completed_spent,
        coalesce(sum(o.total_amount), 0) as total_spent,
        round(avg(o.total_amount), 2) as avg_order_value,
        min(o.order_date) as first_order_date,
        max(o.order_date) as last_order_date
    from ecommerce.customers c
    left join ecommerce.orders o on c.id = o.customer_id
    group by c.id, c.first_name, c.last_name, c.email;
create view ecommerce.order_payment_details as
    select
        o.id as order_id,
        o.order_date,
        i.id as invoice_id,
        i.invoice_date,
        p.id as payment_id,
        p.payment_date,
        p.amount as payment_amount,
        p.payment_method,
        case
            when p.amount is null then 0
            else round(p.amount, 2)
        end as rounded_amount,
        coalesce(p.payment_method, 'none') as method_used
    from ecommerce.orders o
    join ecommerce.invoices i on o.id = i.order_id
    left join ecommerce.payments p on i.id = p.invoice_id;
create index idx_customers_email on ecommerce.customers(email);
create index idx_orders_customer on ecommerce.orders(customer_id);
create index idx_products_sku on ecommerce.products(sku);
create index idx_categories_name on ecommerce.categories(name);
create index idx_product_categories_prod on ecommerce.product_categories(product_id);
create index idx_product_categories_cat on ecommerce.product_categories(category_id);
create index idx_order_items_order on ecommerce.order_items(order_id);
create index idx_order_items_product on ecommerce.order_items(product_id);
create index idx_app_users_username on ecommerce.app_users(username);
create index idx_user_roles_user on ecommerce.user_roles(user_id);
create index idx_user_roles_role on ecommerce.user_roles(role_id);
grant all privileges on schema ecommerce to admin_user;
grant usage on schema ecommerce to app_user;
grant usage on schema ecommerce to analytics_user;
grant all privileges on all tables in schema ecommerce to admin_user;
grant select, insert, update, delete on all tables in schema ecommerce to app_user;
grant select on all tables in schema ecommerce to analytics_user;
grant all privileges on all sequences in schema ecommerce to admin_user;
grant usage on all sequences in schema ecommerce to app_user;
grant select on ecommerce.customer_order_summary to analytics_user;
grant select on ecommerce.order_payment_details to analytics_user;
alter table ecommerce.orders add column shipping_method varchar(50) default 'standard';