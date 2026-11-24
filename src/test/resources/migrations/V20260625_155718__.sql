CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA hr_data;
CREATE SCHEMA finance;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE hr_data.employees (
    id BIGSERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12,2) CHECK (salary >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'active'
);
ALTER TABLE hr_data.employees ADD COLUMN middle_name VARCHAR(50);
CREATE TABLE hr_data.employee_history (
    hist_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES hr_data.employees(id) ON DELETE RESTRICT,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    changed_by VARCHAR(50) NOT NULL,
    change_note TEXT
);
CREATE TABLE finance.transactions (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES hr_data.employees(id) ON DELETE CASCADE,
    transaction_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(14,2) NOT NULL,
    description TEXT
);
GRANT USAGE ON SCHEMA hr_data TO hr_user, reporting_user;
GRANT USAGE ON SCHEMA finance TO finance_user, reporting_user;
GRANT SELECT ON departments TO reporting_user, finance_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_data.employees TO hr_user;
GRANT SELECT ON hr_data.employees TO reporting_user;
GRANT INSERT ON hr_data.employee_history TO hr_user;
GRANT SELECT ON hr_data.employee_history TO reporting_user;
GRANT SELECT, INSERT ON finance.transactions TO finance_user;
GRANT SELECT ON finance.transactions TO reporting_user;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO reporting_user, hr_user;
GRANT USAGE, SELECT ON SEQUENCE hr_data.employees_id_seq TO hr_user;
GRANT USAGE, SELECT ON SEQUENCE hr_data.employee_history_hist_id_seq TO hr_user;
GRANT USAGE, SELECT ON SEQUENCE finance.transactions_id_seq TO finance_user;