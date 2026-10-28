drop role if exists hr_manager;
drop role if exists sales_manager;
drop role if exists report_viewer;
drop schema if exists sales cascade;
drop schema if exists hr cascade;
create schema hr;
create schema sales;
create role hr_manager login password 'iAmAHighlySecure!Password!1';
create role sales_manager login password 'iAmAHighlySecure!Password!1';
create role report_viewer login password 'iAmAHighlySecure!Password!1';
grant usage on schema hr to hr_manager;
grant create on schema hr to hr_manager;
grant usage on schema sales to sales_manager;
grant create on schema sales to sales_manager;
grant usage on schema hr to report_viewer;
grant usage on schema sales to report_viewer;
drop type if exists hr.employee_status cascade;
create type hr.employee_status as enum ('active','inactive','on_leave');
drop sequence if exists hr.employee_id_seq cascade;
create sequence hr.employee_id_seq start with 1 increment by 1 minvalue 1 no cycle;
drop sequence if exists sales.invoice_id_seq cascade;
create sequence sales.invoice_id_seq start with 1000 increment by 1 no cycle;
drop sequence if exists sales.item_id_seq cascade;
create sequence sales.item_id_seq start with 1 increment by 1 no cycle;
drop table if exists hr.departments cascade;
drop table if exists hr.employees cascade;
drop table if exists sales.invoice_items cascade;
drop table if exists sales.invoices cascade;
drop table if exists sales.customers cascade;
create table hr.departments (
    id integer primary key default nextval('hr.employee_id_seq'),
    name varchar(100) not null,
    code char(3) unique not null,
    manager_id integer,
    budget numeric(12,2) default 0.00,
    created_at timestamp without time zone default (current_timestamp at time zone 'UTC'),
    active boolean default true,
    note text,
    check (budget >= 0),
    check (char_length(code) = 3),
    check (char_length(name) > 1)
);
create table hr.employees (
    id integer primary key default nextval('hr.employee_id_seq'),
    department_id integer not null,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    status hr.employee_status default 'active',
    salary numeric(10,2) default round((random() * 60000 + 30000)::numeric,2),
    full_time boolean default (random() > 0.5),
    hire_date date default (current_date - ((random() * 3650)::int)),
    profile json default '{}'::json,
    notes text default repeat('N/A ', 5),
    check (salary >= 10000 and salary <= 200000)
);
alter table hr.departments add constraint fk_manager foreign key (manager_id) references hr.employees(id) on delete cascade;
alter table hr.employees add constraint fk_department foreign key (department_id) references hr.departments(id) on delete cascade;
create table sales.customers (
    id integer primary key,
    company_name text not null,
    contact_name text,
    contact_email varchar(255) check (contact_email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    phone varchar(20),
    address text,
    created_on timestamp without time zone default now(),
    active boolean default true,
    check (char_length(phone) >= 7)
);
create table sales.invoices (
    id integer primary key default nextval('sales.invoice_id_seq'),
    customer_id integer not null,
    invoice_date date default current_date,
    due_date date default (current_date + 30),
    total_amount numeric(12,2) default 0.00,
    paid boolean default false,
    metadata json default '[]'::json,
    check (due_date >= invoice_date)
);
create table sales.invoice_items (
    id integer primary key default nextval('sales.item_id_seq'),
    invoice_id integer not null,
    product_code varchar(20) not null,
    quantity integer default 1 check (quantity > 0),
    unit_price numeric(8,2) not null check (unit_price >= 0),
    discount numeric(5,2) default 0.00 check (discount between 0 and 100),
    line_total numeric(12,2) not null check (line_total >= 0),
    check (line_total = round((quantity * unit_price * (1 - discount / 100))::numeric,2))
);
alter table sales.invoices add constraint fk_invoice_customer foreign key (customer_id) references sales.customers(id) on delete cascade;
alter table sales.invoice_items add constraint fk_item_invoice foreign key (invoice_id) references sales.invoices(id) on delete cascade;
drop index if exists idx_hr_employees_last_first;
create index idx_hr_employees_last_first on hr.employees (last_name, first_name);
drop index if exists idx_sales_invoices_customer_date;
create index idx_sales_invoices_customer_date on sales.invoices (customer_id, invoice_date);
drop index if exists idx_sales_items_product;
create index idx_sales_items_product on sales.invoice_items (product_code);
grant select, insert, update, delete on all tables in schema hr to hr_manager;
grant select, update on hr.employees to hr_manager;
grant select, insert, update, delete on all tables in schema sales to sales_manager;
grant select on all tables in schema hr to report_viewer;
grant select on all tables in schema sales to report_viewer;
grant usage, select on all sequences in schema hr to hr_manager;
grant usage, select on all sequences in schema sales to sales_manager;
grant usage, select on all sequences in schema hr to report_viewer;
grant usage, select on all sequences in schema sales to report_viewer;