DROP VIEW IF EXISTS employee_department_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS purchase_order_details;
DROP TABLE IF EXISTS purchase_orders;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_restricted;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_restricted WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    CONSTRAINT fk_employee_department FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 1000.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_by INT,
    CONSTRAINT fk_projects_creator FOREIGN KEY (created_by) REFERENCES employees (emp_id) ON DELETE RESTRICT
);

CREATE TABLE employee_projects (
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    role VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (emp_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (emp_id) REFERENCES employees (emp_id) ON DELETE CASCADE,
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    lead_time_days INT DEFAULT 7,
    is_discontinued BOOLEAN DEFAULT FALSE,
    last_restocked_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    phone VARCHAR(50),
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL DEFAULT 'USA',
    website VARCHAR(255)
);

CREATE TABLE purchase_orders (
    order_id SERIAL PRIMARY KEY,
    supplier_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expected_delivery DATE,
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    payment_terms VARCHAR(100) DEFAULT 'NET30',
    shipping_method VARCHAR(100),
    CONSTRAINT fk_po_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id) ON DELETE RESTRICT
);

CREATE TABLE purchase_order_details (
    detail_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    received_quantity INT DEFAULT 0,
    line_total NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT fk_pod_order FOREIGN KEY (order_id) REFERENCES purchase_orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_pod_item FOREIGN KEY (item_id) REFERENCES inventory_items (item_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id INT,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;

CREATE VIEW employee_department_summary AS
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.email,
    d.name AS department_name,
    d.budget AS department_budget,
    (SELECT COUNT(*) FROM employee_projects ep WHERE ep.emp_id = e.emp_id) AS active_projects_count
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

INSERT INTO departments (name, budget, description, internal_code) VALUES
('Engineering', 1500000.00, 'Core software engineering and infrastructure department responsible for scaling applications', 'ENG-001'),
('Product Management', 450000.00, 'Product management, UI/UX design, and user research specialists', 'PROD-002'),
('Sales & Marketing', 950000.00, 'Inbound and outbound marketing, corporate sales, and business development initiatives', 'SALES-003'),
('Human Resources', 300000.00, 'Talent acquisition, employee relations, onboarding, and benefit management', 'HR-004'),
('Finance & Accounting', 400000.00, 'Accounts payable, accounts receivable, compliance, tax audit, and long-term financial planning', 'FIN-005');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, dept_id, is_active, notes) VALUES
('John', 'Doe', 'john.doe@company.com', '555-0192', '2020-01-15', 125000.00, 1, TRUE, 'Senior Systems Architect'),
('Jane', 'Smith', 'jane.smith@company.com', '555-0193', '2021-03-22', 98000.00, 2, TRUE, 'Lead Product Owner'),
('Robert', 'Johnson', 'robert.johnson@company.com', '555-0194', '2019-07-10', 145000.00, 1, TRUE, 'Director of Engineering'),
('Emily', 'Davis', 'emily.davis@company.com', '555-0195', '2022-11-01', 75000.00, 3, TRUE, 'Marketing Lead'),
('Michael', 'Brown', 'michael.brown@company.com', '555-0196', '2023-05-15', 88000.00, 5, TRUE, 'Financial Analyst');

INSERT INTO projects (name, description, budget, start_date, end_date, status, created_by) VALUES
('Cloud Infrastructure Migration', 'Migrate on-premise infrastructure to a highly available public cloud framework', 250000.00, '2023-01-10', '2023-12-20', 'IN_PROGRESS', 3),
('ERP System Implementation', 'Deploy the new internal ERP platform for streamlined operational logistics', 500000.00, '2023-04-01', '2024-06-30', 'PLANNING', 3),
('Customer Portal Redesign', 'Revamp customer-facing applications to boost user experience metrics', 120000.00, '2023-09-15', NULL, 'IN_PROGRESS', 2);

INSERT INTO employee_projects (emp_id, project_id, role, hours_allocated) VALUES
(1, 1, 'Infrastructure Architect', 35.50),
(1, 2, 'Consulting Engineer', 10.00),
(2, 2, 'Product Manager', 40.00),
(2, 3, 'Design Supervisor', 15.00),
(3, 1, 'Project Sponsor', 5.00);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_items TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE purchase_orders TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE purchase_order_details TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO erp_admin;
GRANT SELECT ON TABLE employee_department_summary TO erp_admin;

GRANT SELECT ON TABLE departments TO erp_analyst;
GRANT SELECT ON TABLE employees TO erp_analyst;
GRANT SELECT ON TABLE projects TO erp_analyst;
GRANT SELECT ON TABLE employee_projects TO erp_analyst;
GRANT SELECT ON TABLE inventory_items TO erp_analyst;
GRANT SELECT ON TABLE suppliers TO erp_analyst;
GRANT SELECT ON TABLE purchase_orders TO erp_analyst;
GRANT SELECT ON TABLE purchase_order_details TO erp_analyst;
GRANT SELECT ON TABLE audit_logs TO erp_analyst;
GRANT SELECT ON TABLE employee_department_summary TO erp_analyst;

GRANT SELECT ON TABLE inventory_items TO erp_restricted;
GRANT SELECT ON TABLE suppliers TO erp_restricted;
GRANT SELECT, INSERT ON TABLE audit_logs TO erp_restricted;