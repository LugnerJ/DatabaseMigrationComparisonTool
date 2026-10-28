DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS financial_ledgers;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
    department_code VARCHAR(10) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 30000.00),
    hire_date DATE NOT NULL,
    performance_score INT DEFAULT 3 CHECK (performance_score BETWEEN 1 AND 5),
    status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'ON_LEAVE')),
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    allocated_budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'COMPLETED', 'ON_HOLD', 'CANCELLED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    project_role VARCHAR(100) NOT NULL,
    allocation_ratio NUMERIC(3, 2) NOT NULL CHECK (allocation_ratio > 0.00 AND allocation_ratio <= 1.00),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE
);

CREATE TABLE financial_ledgers (
    ledger_id INT PRIMARY KEY,
    account_code VARCHAR(50) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL CHECK (transaction_type IN ('DEBIT', 'CREDIT')),
    amount NUMERIC(15, 2) NOT NULL CHECK (amount > 0),
    balance_after_transaction NUMERIC(15, 2) NOT NULL,
    description TEXT,
    transaction_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id INT PRIMARY KEY,
    target_table VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    user_identifier VARCHAR(100) NOT NULL,
    payload_before JSONB,
    payload_after JSONB,
    system_query TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (
    department_id, 
    department_name, 
    budget, 
    department_code, 
    is_active
) VALUES (
    1, 
    'Engineering & Infrastructure', 
    (500000.00 * 2.5) + (25000.00 / 2.0), 
    'ENG-01', 
    TRUE
);

INSERT INTO departments (
    department_id, 
    department_name, 
    budget, 
    department_code, 
    is_active
) VALUES (
    2, 
    'Human Resources & Talent Acquisition', 
    (150000.00 * 1.1) + 12000.00, 
    'HR-02', 
    TRUE
);

INSERT INTO departments (
    department_id, 
    department_name, 
    budget, 
    department_code, 
    is_active
) VALUES (
    3, 
    'Finance & Strategic Treasury', 
    (800000.00 * 1.5) - 50000.00, 
    'FIN-03', 
    TRUE
);

INSERT INTO departments (
    department_id, 
    department_name, 
    budget, 
    department_code, 
    is_active
) VALUES (
    4, 
    'Marketing & Product Strategy', 
    (300000.00 * 1.25) + 45000.00, 
    'MKT-04', 
    TRUE
);

INSERT INTO employees (
    employee_id, 
    department_id, 
    first_name, 
    last_name, 
    email, 
    salary, 
    hire_date, 
    performance_score, 
    status, 
    metadata
) VALUES (
    101, 
    1, 
    'Alexander', 
    'Hamilton', 
    'alexander.hamilton@enterprise.com', 
    (85000.00 * 1.12) + 5000.00, 
    '2020-01-15', 
    5, 
    'ACTIVE', 
    '{"skills": ["Go", "Kubernetes", "PostgreSQL"], "office": "New York", "equipment": {"laptop": "MacBook Pro 16", "monitor": "Dell 32"}}'::jsonb
);

INSERT INTO employees (
    employee_id, 
    department_id, 
    first_name, 
    last_name, 
    email, 
    salary, 
    hire_date, 
    performance_score, 
    status, 
    metadata
) VALUES (
    102, 
    1, 
    'Elizabeth', 
    'Schuyler', 
    'elizabeth.schuyler@enterprise.com', 
    (75000.00 * 1.08) + 3000.00, 
    '2021-03-22', 
    4, 
    'ACTIVE', 
    '{"skills": ["Python", "AWS", "Terraform"], "office": "New York", "equipment": {"laptop": "MacBook Air 15"}}'::jsonb
);

INSERT INTO employees (
    employee_id, 
    department_id, 
    first_name, 
    last_name, 
    email, 
    salary, 
    hire_date, 
    performance_score, 
    status, 
    metadata
) VALUES (
    103, 
    2, 
    'Angelica', 
    'Church', 
    'angelica.church@enterprise.com', 
    (65000.00 * 1.05), 
    '2019-06-10', 
    4, 
    'ACTIVE', 
    '{"skills": ["Recruiting", "HRIS", "Conflict Resolution"], "office": "London"}'::jsonb
);

INSERT INTO employees (
    employee_id, 
    department_id, 
    first_name, 
    last_name, 
    email, 
    salary, 
    hire_date, 
    performance_score, 
    status, 
    metadata
) VALUES (
    104, 
    3, 
    'Aaron', 
    'Burr', 
    'aaron.burr@enterprise.com', 
    (110000.00 * 1.15) - 2000.00, 
    '2018-11-01', 
    3, 
    'ACTIVE', 
    '{"skills": ["Financial Modeling", "Excel", "SAP"], "office": "New York"}'::jsonb
);

INSERT INTO employees (
    employee_id, 
    department_id, 
    first_name, 
    last_name, 
    email, 
    salary, 
    hire_date, 
    performance_score, 
    status, 
    metadata
) VALUES (
    105, 
    4, 
    'Marquis', 
    'Lafayette', 
    'marquis.lafayette@enterprise.com', 
    (95000.00 * 1.20) + 10000.00, 
    '2020-08-14', 
    5, 
    'ACTIVE', 
    '{"skills": ["Product Management", "SQL", "Agile"], "office": "Paris", "languages": ["French", "English"]}'::jsonb
);

INSERT INTO employees (
    employee_id, 
    department_id, 
    first_name, 
    last_name, 
    email, 
    salary, 
    hire_date, 
    performance_score, 
    status, 
    metadata
) VALUES (
    106, 
    1, 
    'John', 
    'Laurens', 
    'john.laurens@enterprise.com', 
    (70000.00 * 1.02), 
    '2022-02-18', 
    3, 
    'SUSPENDED', 
    '{"skills": ["C++", "Embedded Systems"], "office": "Boston"}'::jsonb
);

INSERT INTO projects (
    project_id, 
    project_name, 
    description, 
    allocated_budget, 
    start_date, 
    end_date, 
    project_status
) VALUES (
    501, 
    'Cloud Migration Phase 3', 
    'Migration of core legacy financial databases to highly available multi-region PostgreSQL clusters', 
    (300000.00 * 0.85) + 15000.00, 
    '2023-01-10', 
    '2024-06-30', 
    'ACTIVE'
);

INSERT INTO projects (
    project_id, 
    project_name, 
    description, 
    allocated_budget, 
    start_date, 
    end_date, 
    project_status
) VALUES (
    502, 
    'Next-Gen HR Portal', 
    'Development of an employee self-service platform featuring integrated benefits management', 
    (120000.00 * 0.90), 
    '2023-05-01', 
    NULL, 
    'ACTIVE'
);

INSERT INTO projects (
    project_id, 
    project_name, 
    description, 
    allocated_budget, 
    start_date, 
    end_date, 
    project_status
) VALUES (
    503, 
    'Global Treasury Reconciliation', 
    'Automated transaction matching system processing up to 10M events daily', 
    (500000.00 * 1.10) - 20000.00, 
    '2022-09-15', 
    '2023-12-31', 
    'COMPLETED'
);

INSERT INTO projects (
    project_id, 
    project_name, 
    description, 
    allocated_budget, 
    start_date, 
    end_date, 
    project_status
) VALUES (
    504, 
    'Brand Identity Relaunch', 
    'Comprehensive refresh of digital presence and marketing collateral across global markets', 
    (150000.00 * 1.05), 
    '2024-02-01', 
    NULL, 
    'PLANNING'
);

INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (101, 501, 'Lead Infrastructure Architect', 0.60);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (101, 503, 'Database Performance Specialist', 0.40);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (102, 501, 'Senior DevOps Engineer', 0.80);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (102, 502, 'Backend Developer', 0.20);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (103, 502, 'HR Business Partner', 0.50);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (104, 503, 'Principal Financial Analyst', 1.00);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (105, 504, 'Product Director', 0.75);
INSERT INTO employee_projects (employee_id, project_id, project_role, allocation_ratio) VALUES (105, 502, 'Product Advisor', 0.25);

INSERT INTO financial_ledgers (
    ledger_id, 
    account_code, 
    transaction_type, 
    amount, 
    balance_after_transaction, 
    description
) VALUES (
    9001, 
    'ACC-ENG-101', 
    'DEBIT', 
    270000.00, 
    1500000.00 - 270000.00, 
    'Funding allocation for Cloud Migration Phase 3 project setup'
);

INSERT INTO financial_ledgers (
    ledger_id, 
    account_code, 
    transaction_type, 
    amount, 
    balance_after_transaction, 
    description
) VALUES (
    9002, 
    'ACC-MKT-402', 
    'DEBIT', 
    157500.00, 
    (1500000.00 - 270000.00) - 157500.00, 
    'Marketing brand campaign initial design sprint deposit'
);

INSERT INTO financial_ledgers (
    ledger_id, 
    account_code, 
    transaction_type, 
    amount, 
    balance_after_transaction, 
    description
) VALUES (
    9003, 
    'ACC-FIN-999', 
    'CREDIT', 
    530000.00, 
    ((1500000.00 - 270000.00) - 157500.00) + 530000.00, 
    'Quarterly enterprise platform licensing revenue consolidation'
);

INSERT INTO financial_ledgers (
    ledger_id, 
    account_code, 
    transaction_type, 
    amount, 
    balance_after_transaction, 
    description
) VALUES (
    9004, 
    'ACC-HR-202', 
    'DEBIT', 
    108000.00, 
    (((1500000.00 - 270000.00) - 157500.00) + 530000.00) - 108000.00, 
    'Portal development milestone 1 external consulting payout'
);

INSERT INTO audit_logs (
    audit_id, 
    target_table, 
    operation_type, 
    user_identifier, 
    payload_before, 
    payload_after, 
    system_query
) VALUES (
    8001, 
    'employees', 
    'INSERT', 
    'admin_provisioner', 
    NULL, 
    '{"employee_id": 101, "status": "ACTIVE", "salary": 100200.00}'::jsonb, 
    'INSERT INTO employees (employee_id, first_name, last_name, salary) VALUES (101, ''Alexander'', ''Hamilton'', 100200.00);'
);

INSERT INTO audit_logs (
    audit_id, 
    target_table, 
    operation_type, 
    user_identifier, 
    payload_before, 
    payload_after, 
    system_query
) VALUES (
    8002, 
    'employees', 
    'UPDATE', 
    'admin_provisioner', 
    '{"employee_id": 106, "status": "ACTIVE"}'::jsonb, 
    '{"employee_id": 106, "status": "SUSPENDED"}'::jsonb, 
    'UPDATE employees SET status = ''SUSPENDED'' WHERE employee_id = 106;'
);

INSERT INTO audit_logs (
    audit_id, 
    target_table, 
    operation_type, 
    user_identifier, 
    payload_before, 
    payload_after, 
    system_query
) VALUES (
    8003, 
    'projects', 
    'INSERT', 
    'pm_system', 
    NULL, 
    '{"project_id": 504, "status": "PLANNING", "budget": 157500.00}'::jsonb, 
    'INSERT INTO projects (project_id, project_name, allocated_budget) VALUES (504, ''Brand Identity Relaunch'', 157500.00);'
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE financial_ledgers TO application_user;
GRANT SELECT ON TABLE audit_logs TO application_user;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE employee_projects TO reporting_user;

GRANT SELECT, INSERT ON TABLE audit_logs TO audit_user;
GRANT SELECT ON TABLE financial_ledgers TO audit_user;
GRANT SELECT ON TABLE employees TO audit_user;
GRANT SELECT ON TABLE departments TO audit_user;
GRANT SELECT ON TABLE projects TO audit_user;