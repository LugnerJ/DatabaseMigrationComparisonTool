DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS billing_admin_user;
DROP USER IF EXISTS report_viewer_user;
DROP USER IF EXISTS hr_manager_user;

CREATE USER billing_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id UUID PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT (50000.00 * (1.0 + (EXTRACT(MONTH FROM CURRENT_DATE) * 0.02))),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_budget_positive CHECK (budget > 0.00)
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY,
    department_id UUID REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INTEGER DEFAULT 3,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_perf CHECK (performance_score >= 1 AND performance_score <= 5),
    CONSTRAINT chk_status CHECK (status IN ('ACTIVE', 'SUSPENDED', 'TERMINATED', 'ON_LEAVE')),
    CONSTRAINT chk_complex_salary CHECK (
        (status = 'TERMINATED' AND salary >= 0.00) OR
        (status = 'ACTIVE' AND salary >= (
            CASE 
                WHEN performance_score = 5 THEN 75000.00
                WHEN performance_score = 4 THEN 60000.00
                WHEN performance_score = 3 THEN 45000.00
                ELSE 30000.00
            END
        )) OR
        (status IN ('SUSPENDED', 'ON_LEAVE'))
    )
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(200),
    contact_email VARCHAR(255) UNIQUE,
    credit_limit NUMERIC(15, 2) DEFAULT 50000.00,
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_credit_limit CHECK (credit_limit >= 0.00)
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY,
    department_id UUID REFERENCES departments(department_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE NOT NULL,
    actual_end_date DATE,
    status VARCHAR(30) DEFAULT 'PLANNING',
    project_budget NUMERIC(15, 2) NOT NULL,
    CONSTRAINT chk_proj_status CHECK (status IN ('PLANNING', 'IN_PROGRESS', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    CONSTRAINT chk_project_duration CHECK (
        (estimated_end_date >= start_date) AND
        (EXTRACT(epoch FROM (estimated_end_date::timestamp - start_date::timestamp)) / 86400.00 <= 1825.00)
    ),
    CONSTRAINT chk_actual_end CHECK (actual_end_date IS NULL OR actual_end_date >= start_date),
    CONSTRAINT chk_proj_budget CHECK (project_budget > 0.00)
);

CREATE TABLE tasks (
    task_id UUID PRIMARY KEY,
    project_id UUID REFERENCES projects(project_id),
    assigned_employee_id UUID REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(10) DEFAULT 'MEDIUM',
    estimated_hours NUMERIC(6, 2) DEFAULT 0.00,
    actual_hours NUMERIC(6, 2) DEFAULT 0.00,
    completed_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT chk_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT chk_est_hours CHECK (estimated_hours >= 0.00),
    CONSTRAINT chk_act_hours CHECK (actual_hours >= 0.00)
);

CREATE TABLE timesheets (
    timesheet_id UUID PRIMARY KEY,
    employee_id UUID REFERENCES employees(employee_id),
    task_id UUID REFERENCES tasks(task_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) NOT NULL,
    description TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    approved_by UUID REFERENCES employees(employee_id),
    CONSTRAINT chk_timesheet_hours CHECK (
        (hours_worked > 0.00 AND hours_worked <= 16.00) OR
        (hours_worked > 16.00 AND hours_worked <= 24.00 AND description IS NOT NULL AND LENGTH(description) >= 20)
    )
);

CREATE TABLE invoices (
    invoice_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id),
    project_id UUID REFERENCES projects(project_id),
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.0500,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'DRAFT',
    CONSTRAINT chk_inv_status CHECK (status IN ('DRAFT', 'SENT', 'PAID', 'OVERDUE', 'VOIDED')),
    CONSTRAINT chk_due_date CHECK (due_date >= invoice_date),
    CONSTRAINT chk_totals CHECK (total_amount >= subtotal),
    CONSTRAINT chk_tax_calc CHECK (tax_amount = (subtotal * tax_rate))
);

CREATE TABLE invoice_items (
    invoice_item_id UUID PRIMARY KEY,
    invoice_id UUID REFERENCES invoices(invoice_id),
    item_description VARCHAR(255) NOT NULL,
    quantity NUMERIC(10, 2) NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount NUMERIC(15, 2) DEFAULT 0.00,
    total_price NUMERIC(15, 2) NOT NULL,
    CONSTRAINT chk_quantity CHECK (quantity > 0.00),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_discount CHECK (discount >= 0.00 AND discount <= (quantity * unit_price)),
    CONSTRAINT chk_total_calc CHECK (total_price = ((quantity * unit_price) - discount))
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSONB,
    new_values JSONB,
    CONSTRAINT chk_operation CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE departments ADD COLUMN internal_notes VARCHAR(500) DEFAULT NULL;
ALTER TABLE employees ADD COLUMN passport_hash VARCHAR(64) DEFAULT NULL;
ALTER TABLE customers ADD COLUMN web_portal_url VARCHAR(255) DEFAULT NULL;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO billing_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_items TO billing_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO billing_admin_user;
GRANT SELECT ON TABLE departments TO billing_admin_user;
GRANT SELECT ON TABLE employees TO billing_admin_user;
GRANT SELECT ON TABLE projects TO billing_admin_user;

GRANT SELECT ON TABLE departments TO report_viewer_user;
GRANT SELECT ON TABLE employees TO report_viewer_user;
GRANT SELECT ON TABLE customers TO report_viewer_user;
GRANT SELECT ON TABLE projects TO report_viewer_user;
GRANT SELECT ON TABLE tasks TO report_viewer_user;
GRANT SELECT ON TABLE timesheets TO report_viewer_user;
GRANT SELECT ON TABLE invoices TO report_viewer_user;
GRANT SELECT ON TABLE invoice_items TO report_viewer_user;
GRANT SELECT ON TABLE audit_logs TO report_viewer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE timesheets TO hr_manager_user;
GRANT SELECT ON TABLE tasks TO hr_manager_user;
GRANT SELECT ON TABLE projects TO hr_manager_user;