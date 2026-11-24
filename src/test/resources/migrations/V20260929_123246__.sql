DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE OR REPLACE FUNCTION public.safely_drop_migration_roles() RETURNS void AS $$
DECLARE
    r text;
BEGIN
    FOR r IN SELECT * FROM (VALUES ('migration_admin'), ('migration_writer'), ('migration_reader')) AS t(name) LOOP
        IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = r) THEN
            EXECUTE format('REVOKE ALL PRIVILEGES ON SCHEMA public FROM %I', r);
            EXECUTE format('DROP ROLE %I', r);
        END IF;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

SELECT public.safely_drop_migration_roles();
DROP FUNCTION public.safely_drop_migration_roles();

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT (100000.00 * 2.5),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT DEFAULT 'Department established for corporate operations and general administration purposes'
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    text_email_format VARCHAR(255) GENERATED ALWAYS AS (email) STORED,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100) DEFAULT 'Junior Associate',
    status VARCHAR(50) DEFAULT 'Active',
    is_manager BOOLEAN DEFAULT FALSE,
    performance_multiplier NUMERIC(3, 2) DEFAULT (0.50 + 0.50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    estimated_cost NUMERIC(12, 2) DEFAULT (25000.00 * 2.00),
    actual_cost NUMERIC(12, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'Planning'
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT (20.00 + 20.00),
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    remarks VARCHAR(500) DEFAULT 'Automatic migration tracking system log entry generated during schema mutation'
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;

INSERT INTO departments (dept_name, budget, description) VALUES
('Human Resources and Talent Acquisition Division', 450000.00 + (12500.50 * 4), 'Responsible for sourcing, vetting, hiring, onboarding, and retaining top-tier talent while managing internal conflict resolution processes'),
('Research and Advanced Development Engineering Group', 1200000.00 - (50000.00 / 2), 'Focusing on cutting-edge research, next-generation product design, artificial intelligence integration, and systems architecture'),
('Global Marketing and Brand Awareness Strategy', 750000.00 * 1.15, 'Managing international advertising campaigns, public relations, trade shows, social media presence, and brand equity metrics'),
('Enterprise Sales and Strategic Account Management', 950000.00 + (10000.00 * 12), 'Driving revenue growth through direct sales, enterprise contract negotiations, channel partnerships, and customer success initiatives');

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title, status, is_manager) VALUES
('Alexander', 'Hamilton', 'alexander.hamilton@corporate.domain.com', '2020-01-15', 1, 'Chief Talent Officer', 'Active', TRUE),
('Elizabeth', 'Schuyler', 'elizabeth.schuyler@corporate.domain.com', '2021-03-22', 1, 'Senior Recruiter', 'Active', FALSE),
('Thomas', 'Jefferson', 'thomas.jefferson@corporate.domain.com', '2019-06-01', 2, 'Principal Research Architect', 'Active', TRUE),
('James', 'Madison', 'james.madison@corporate.domain.com', '2022-11-10', 2, 'Senior Backend Engineer', 'Active', FALSE),
('George', 'Washington', 'george.washington@corporate.domain.com', '2018-01-01', 3, 'Vice President of Brand Strategy', 'Active', TRUE),
('John', 'Adams', 'john.adams@corporate.domain.com', '2020-07-19', 4, 'Director of Strategic Enterprise Accounts', 'Active', TRUE),
('Abigail', 'Smith', 'abigail.smith@corporate.domain.com', '2021-09-05', 4, 'Enterprise Key Account Manager', 'Active', FALSE);

INSERT INTO projects (project_name, start_date, end_date, estimated_cost, actual_cost, project_status) VALUES
('Project Alpha: Quantum Computing Infrastructure Migration', '2023-01-01', '2023-12-31', 500000.00 * 1.50, 680000.00, 'Completed'),
('Project Beta: Internationalized Marketing Campaign 2024', '2024-02-01', NULL, 150000.00 + 75000.00, 45000.00, 'In Progress'),
('Project Gamma: Next-Gen Federated AI Training Engine', '2024-05-15', NULL, 850000.00, 120000.00, 'In Progress');

INSERT INTO employee_projects (emp_id, project_id, assigned_date, role_in_project, hours_allocated) VALUES
(3, 1, '2023-01-01', 'Lead Infrastructure Architect', 40.00),
(4, 1, '2023-01-15', 'Core Engine Developer', 35.00),
(5, 2, '2024-02-01', 'Executive Campaign Sponsor', 10.00),
(3, 3, '2024-05-15', 'Principal Investigator', 30.00),
(4, 3, '2024-05-15', 'Distributed Systems Specialist', 40.00),
(6, 2, '2024-02-15', 'Sales Channel Alignment Coordinator', 15.00);

INSERT INTO salaries (emp_id, base_salary, bonus, effective_date, currency) VALUES
(1, 145000.00, 15000.00 + (2500.00 * 2), '2023-01-01', 'USD'),
(2, 95000.00, 5000.00, '2023-01-01', 'USD'),
(3, 210000.00, 35000.00, '2023-01-01', 'USD'),
(4, 155000.00, 20000.00, '2023-01-01', 'USD'),
(5, 185000.00, 25000.00, '2023-01-01', 'USD'),
(6, 175000.00, 30000.00, '2023-01-01', 'USD'),
(7, 115000.00, 15000.00, '2023-01-01', 'USD');

UPDATE employees
SET performance_multiplier = (
    CASE
        WHEN job_title LIKE '%Chief%' THEN 1.45
        WHEN job_title LIKE '%Principal%' THEN 1.35
        WHEN job_title LIKE '%Director%' OR job_title LIKE '%Vice President%' THEN 1.30
        WHEN job_title LIKE '%Senior%' THEN 1.15
        ELSE 1.00 + (0.02 * (EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM hire_date)))
    END
)
WHERE status = 'Active';

UPDATE salaries
SET base_salary = base_salary * (
    SELECT performance_multiplier 
    FROM employees 
    WHERE employees.emp_id = salaries.emp_id
)
WHERE effective_date >= '2023-01-01';

INSERT INTO audit_logs (table_name, operation, old_values, new_values, remarks) VALUES
('employees', 'UPDATE', 'All active employee profiles updated during performance assessment review', 'performance_multiplier field mutated based on job_title criteria', 'Migration step completed successfully'),
('salaries', 'UPDATE', 'Base salaries calculated and adjusted according to employee performance multiplier parameters', 'base_salary scaled appropriately', 'Salary restructuring operation committed');

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;