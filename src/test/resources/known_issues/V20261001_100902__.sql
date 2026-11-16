DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;

DROP SCHEMA IF EXISTS public;
CREATE SCHEMA public;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_author;
DROP USER IF EXISTS migration_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_author WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(255) UNIQUE,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    hq_address VARCHAR(500),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(organization_id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    cost_center VARCHAR(100) UNIQUE,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    hire_date DATE NOT NULL,
    termination_date DATE,
    job_title VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(12, 2),
    actual_cost NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    allocated_hours_per_week NUMERIC(5, 2) DEFAULT 40.00,
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    reason_for_change TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN billing_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;

CREATE INDEX idx_org_active ON organizations(is_active);
CREATE INDEX idx_dept_org ON departments(organization_id);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_emp_proj_emp ON employee_projects(employee_id);
CREATE INDEX idx_emp_proj_proj ON employee_projects(project_id);
CREATE INDEX idx_sal_emp ON salaries(employee_id);
CREATE INDEX idx_audit_table ON audit_logs(table_name, action_performed);

INSERT INTO organizations (name, legal_name, tax_id, hq_address, annual_revenue, billing_email) VALUES
('Acme Corp', 'Acme Corporation International Inc.', 'US-998877665', '123 Enterprise Way, Silicon Valley, CA', 25000000.00, 'billing@acme.com'),
('Globex International', 'Globex Holdings Group', 'US-112233445', '456 Global Plaza, New York, NY', 85000000.00, 'billing@globex.com'),
('Initech LLC', 'Initech Software Solutions', 'US-554433221', '789 Office Park, Austin, TX', 12000000.00, 'billing@initech.com');

INSERT INTO departments (organization_id, name, cost_center, budget, description) VALUES
((SELECT organization_id FROM organizations WHERE name = 'Acme Corp'), 'Research and Development', 'CC-RND-001', 500000.00, 'Focuses on core scientific innovations'),
((SELECT organization_id FROM organizations WHERE name = 'Acme Corp'), 'Sales and Marketing', 'CC-SLS-002', 350000.00, 'Responsible for regional and global campaigns'),
((SELECT organization_id FROM organizations WHERE name = 'Globex International'), 'Engineering', 'CC-ENG-101', 1200000.00, 'Maintains production services and cloud architectures'),
((SELECT organization_id FROM organizations WHERE name = 'Initech LLC'), 'Quality Assurance', 'CC-QA-201', 150000.00, 'Ensures product compliance and robustness');

INSERT INTO employees (department_id, first_name, last_name, email, phone, hire_date, job_title) VALUES
((SELECT department_id FROM departments WHERE cost_center = 'CC-RND-001'), 'John', 'Doe', 'john.doe@acme.com', '555-0101', '2020-01-15', 'Lead Scientist'),
((SELECT department_id FROM departments WHERE cost_center = 'CC-RND-001'), 'Jane', 'Smith', 'jane.smith@acme.com', '555-0102', '2021-03-10', 'Senior Researcher'),
((SELECT department_id FROM departments WHERE cost_center = 'CC-SLS-002'), 'Alice', 'Johnson', 'alice.j@acme.com', '555-0201', '2019-06-01', 'Marketing Director'),
((SELECT department_id FROM departments WHERE cost_center = 'CC-ENG-101'), 'Bob', 'Miller', 'bob.miller@globex.com', '555-1001', '2018-11-20', 'Principal Engineer'),
((SELECT department_id FROM departments WHERE cost_center = 'CC-QA-201'), 'Peter', 'Gibbons', 'peter.gibbons@initech.com', '555-2001', '2022-05-01', 'Software Engineer');

INSERT INTO projects (department_id, name, description, start_date, estimated_budget) VALUES
((SELECT department_id FROM departments WHERE cost_center = 'CC-RND-001'), 'Project Manhattan', 'Classified deep-tech research initiative.', '2023-01-01', 250000.00),
((SELECT department_id FROM departments WHERE cost_center = 'CC-ENG-101'), 'Project Titan', 'Enterprise scale migration to multi-region infrastructure.', '2023-06-15', 750000.00),
((SELECT department_id FROM departments WHERE cost_center = 'CC-QA-201'), 'Project TPS', 'Automation of daily workflow and standardized reporting systems.', '2023-08-01', 50000.00);

INSERT INTO employee_projects (employee_id, project_id, allocated_hours_per_week, role_in_project) VALUES
((SELECT employee_id FROM employees WHERE email = 'john.doe@acme.com'), (SELECT project_id FROM projects WHERE name = 'Project Manhattan'), 30.00, 'Principal Investigator'),
((SELECT employee_id FROM employees WHERE email = 'jane.smith@acme.com'), (SELECT project_id FROM projects WHERE name = 'Project Manhattan'), 40.00, 'Lead Analyst'),
((SELECT employee_id FROM employees WHERE email = 'bob.miller@globex.com'), (SELECT project_id FROM projects WHERE name = 'Project Titan'), 40.00, 'Infrastructure Architect'),
((SELECT employee_id FROM employees WHERE email = 'peter.gibbons@initech.com'), (SELECT project_id FROM projects WHERE name = 'Project TPS'), 20.00, 'Developer');

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, reason_for_change) VALUES
((SELECT employee_id FROM employees WHERE email = 'john.doe@acme.com'), 120000.00, 15000.00, '2020-01-15', 'Initial Contract'),
((SELECT employee_id FROM employees WHERE email = 'john.doe@acme.com'), 128000.00, 18000.00, '2022-01-15', 'Annual Performance Raise'),
((SELECT employee_id FROM employees WHERE email = 'jane.smith@acme.com'), 95000.00, 8000.00, '2021-03-10', 'Initial Contract'),
((SELECT employee_id FROM employees WHERE email = 'bob.miller@globex.com'), 160000.00, 30000.00, '2018-11-20', 'Initial Contract'),
((SELECT employee_id FROM employees WHERE email = 'peter.gibbons@initech.com'), 80000.00, 500.00, '2022-05-01', 'Initial Contract');

INSERT INTO audit_logs (table_name, action_performed, record_id, new_values) VALUES
('organizations', 'INSERT', (SELECT organization_id FROM organizations WHERE name = 'Acme Corp'), '{"name": "Acme Corp", "is_active": true}'),
('employees', 'INSERT', (SELECT employee_id FROM employees WHERE email = 'john.doe@acme.com'), '{"first_name": "John", "last_name": "Doe"}');

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reader;

GRANT USAGE ON SCHEMA public TO migration_author;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_author;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_author;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;