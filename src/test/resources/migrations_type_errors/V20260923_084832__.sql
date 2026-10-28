DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS department_locations;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT check_budget CHECK (budget >= 0.00 AND budget <= 1000000000.00),
    CONSTRAINT check_name_length CHECK (char_length(name) >= 3)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL,
    first_name VARCHAR(75) NOT NULL,
    last_name VARCHAR(75) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INT DEFAULT 3,
    status VARCHAR(50) NOT NULL DEFAULT 'Active',
    employment_type VARCHAR(50) DEFAULT 'Full-Time',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_departments FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE CASCADE,
    CONSTRAINT check_salary CHECK (salary > 0.00),
    CONSTRAINT check_performance CHECK (performance_score >= 1 AND performance_score <= 5),
    CONSTRAINT check_email_format CHECK (email LIKE '%@%.%'),
    CONSTRAINT check_status CHECK (status IN ('Active', 'On Leave', 'Suspended', 'Terminated'))
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'Planning',
    priority VARCHAR(20) DEFAULT 'Medium',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT check_project_budget CHECK (budget >= 0.00),
    CONSTRAINT check_spent_amount CHECK (spent_amount >= 0.00 AND spent_amount <= budget),
    CONSTRAINT check_project_status CHECK (status IN ('Planning', 'Active', 'On Hold', 'Completed', 'Cancelled'))
);

CREATE TABLE employee_projects (
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    role VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (emp_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (emp_id) REFERENCES employees (emp_id) ON DELETE CASCADE,
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE,
    CONSTRAINT check_hours CHECK (hours_allocated > 0.00 AND hours_allocated <= 168.00)
);

CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(10) NOT NULL,
    description TEXT,
    reference_code VARCHAR(100) NOT NULL,
    is_audited BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_financial_dept FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE CASCADE,
    CONSTRAINT check_transaction_type CHECK (transaction_type IN ('DEBIT', 'CREDIT')),
    CONSTRAINT check_amount_positive CHECK (amount > 0.00),
    CONSTRAINT check_reference_code CHECK (char_length(reference_code) >= 5)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    severity VARCHAR(20) DEFAULT 'INFO',
    CONSTRAINT check_severity CHECK (severity IN ('INFO', 'WARNING', 'ERROR', 'CRITICAL'))
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL,
    reviewer_id INT NOT NULL,
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    technical_skills INT NOT NULL,
    communication_skills INT NOT NULL,
    reliability INT NOT NULL,
    overall_rating NUMERIC(3,2) DEFAULT 0.00,
    feedback TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_review_employee FOREIGN KEY (emp_id) REFERENCES employees (emp_id) ON DELETE CASCADE,
    CONSTRAINT fk_review_reviewer FOREIGN KEY (reviewer_id) REFERENCES employees (emp_id) ON DELETE CASCADE,
    CONSTRAINT check_tech CHECK (technical_skills >= 1 AND technical_skills <= 5),
    CONSTRAINT check_comm CHECK (communication_skills >= 1 AND communication_skills <= 5),
    CONSTRAINT check_rel CHECK (reliability >= 1 AND reliability <= 5)
);

CREATE TABLE department_locations (
    location_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL,
    building_name VARCHAR(100) NOT NULL,
    floor_number INT NOT NULL,
    office_suite VARCHAR(50),
    is_headquarters BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_location_dept FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE CASCADE,
    CONSTRAINT check_floor CHECK (floor_number >= -2 AND floor_number <= 100)
);

INSERT INTO departments (name, description, budget) VALUES 
('Engineering', 'Core software engineering and development department.', 750000.00),
('Marketing', 'Global marketing, branding, and customer outreach.', 350000.00),
('Human Resources', 'Talent acquisition, employee relations, and operations.', 150000.00),
('Finance & Accounting', 'Corporate financial management, tax, and auditing.', 500000.00),
('Executive', 'Strategic leadership and company steering.', 250000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, salary, performance_score, status, employment_type) VALUES
(1, 'Alice', 'Smith', 'alice.smith@company.com', 120000.00, 5, 'Active', 'Full-Time'),
(1, 'Bob', 'Jones', 'bob.jones@company.com', 95000.00, 4, 'Active', 'Full-Time'),
(2, 'Charlie', 'Brown', 'charlie.brown@company.com', 80000.00, 3, 'Active', 'Full-Time'),
(3, 'Diana', 'Prince', 'diana.prince@company.com', 90000.00, 5, 'Active', 'Full-Time'),
(4, 'Evan', 'Wright', 'evan.wright@company.com', 110000.00, 4, 'Active', 'Full-Time'),
(1, 'Fiona', 'Gallagher', 'fiona.gallagher@company.com', 105000.00, 3, 'On Leave', 'Full-Time'),
(2, 'George', 'Costanza', 'george.costanza@company.com', 70000.00, 2, 'Suspended', 'Part-Time');

INSERT INTO projects (name, description, start_date, end_date, budget, spent_amount, status, priority) VALUES
('Project Apollo', 'Re-platforming the legacy monolith application into microservices.', '2024-01-15', '2024-12-31', 500000.00, 120000.00, 'Active', 'High'),
('Project Falcon', 'Marketing campaign targeting European enterprise clients.', '2024-03-01', '2024-08-31', 150000.00, 45000.00, 'Active', 'Medium'),
('HR Automation', 'Implementing custom automated payroll and feedback systems.', '2024-05-01', NULL, 80000.00, 10000.00, 'Planning', 'Low');

INSERT INTO employee_projects (emp_id, project_id, role, hours_allocated) VALUES
(1, 1, 'Lead Architect', 40.00),
(2, 1, 'Senior Backend Engineer', 35.00),
(3, 2, 'Campaign Strategist', 20.00),
(4, 3, 'HR Coordinator', 15.00),
(5, 1, 'Financial Advisor', 10.00);

INSERT INTO financial_records (dept_id, amount, transaction_type, description, reference_code) VALUES
(1, 12000.00, 'DEBIT', 'Purchase of cloud computing server instances', 'REF-ENG-2024-001'),
(2, 4500.00, 'DEBIT', 'Sponsorship package for international tech summit', 'REF-MKT-2024-002'),
(4, 250000.00, 'CREDIT', 'Quarterly budget allocation deposit', 'REF-FIN-2024-003'),
(3, 1200.00, 'DEBIT', 'Recruitment platform premium subscription', 'REF-HR-2024-004');

INSERT INTO performance_reviews (emp_id, reviewer_id, technical_skills, communication_skills, reliability, feedback) VALUES
(1, 5, 5, 4, 5, 'Exceptional architect with great vision.'),
(2, 1, 4, 3, 5, 'Very reliable engineer, works diligently on complex tasks.'),
(3, 5, 3, 5, 4, 'Excellent marketing skills, very outgoing and cooperative.'),
(4, 5, 4, 4, 4, 'Great handling of difficult personnel issues.');

INSERT INTO department_locations (dept_id, building_name, floor_number, office_suite, is_headquarters) VALUES
(1, 'Tech Tower', 14, 'Suite 1400', TRUE),
(2, 'Creative Hub', 3, 'Suite 302', FALSE),
(3, 'People Palace', 1, 'Suite 101', FALSE),
(4, 'Financial Center', 22, 'Suite 2210', FALSE),
(5, 'Tech Tower', 15, 'Suite 1500', TRUE);

ALTER TABLE employees ADD COLUMN system_code VARCHAR(255) DEFAULT (
    UPPER(
        SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8) || '-' || 
        SUBSTRING(MD5(RANDOM()::TEXT) FROM 9 FOR 4) || '-' || 
        SUBSTRING(MD5(RANDOM()::TEXT) FROM 13 FOR 4)
    )
);

UPDATE employees SET system_code = UPPER(
    SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8) || '-' || 
    SUBSTRING(MD5(RANDOM()::TEXT) FROM 9 FOR 4) || '-' || 
    SUBSTRING(MD5(RANDOM()::TEXT) FROM 13 FOR 4)
);

ALTER TABLE departments ADD COLUMN tax_identifier VARCHAR(50);

UPDATE departments SET tax_identifier = (
    'TAX-' || UPPER(SUBSTRING(MD5(name) FROM 1 FOR 6)) || '-' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD')
);

ALTER TABLE employees ADD COLUMN daily_rate NUMERIC(10, 2);

UPDATE employees SET daily_rate = (
    ROUND((salary / 260.00), 2)
);

ALTER TABLE employees ADD COLUMN bonus_multiplier NUMERIC(3, 2);

UPDATE employees SET bonus_multiplier = (
    CASE 
        WHEN performance_score = 5 THEN 1.50
        WHEN performance_score = 4 THEN 1.25
        WHEN performance_score = 3 THEN 1.00
        ELSE 0.50
    END
);

ALTER TABLE projects ADD COLUMN duration_days INT;

UPDATE projects SET duration_days = (
    CASE 
        WHEN end_date IS NOT NULL THEN (end_date - start_date)
        ELSE NULL
    END
);

ALTER TABLE performance_reviews ADD COLUMN reviewer_comments_length INT;

UPDATE performance_reviews SET reviewer_comments_length = (
    CASE 
        WHEN feedback IS NOT NULL THEN char_length(feedback)
        ELSE 0
    END
);

ALTER TABLE department_locations ADD COLUMN full_location_string VARCHAR(255);

UPDATE department_locations SET full_location_string = (
    building_name || ', Floor ' || TO_CHAR(floor_number, '999') || COALESCE(', ' || office_suite, '')
);

UPDATE employees 
SET salary = salary * 1.05 
WHERE performance_score >= 4 AND status = 'Active';

UPDATE projects 
SET spent_amount = spent_amount + 1250.00 
WHERE status = 'Active' AND priority = 'High';

UPDATE performance_reviews 
SET overall_rating = ROUND(((technical_skills + communication_skills + reliability) / 3.0), 2);

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;