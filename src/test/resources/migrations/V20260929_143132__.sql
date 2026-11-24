DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_developer;

CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    manager_name VARCHAR(100),
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    amount NUMERIC(15, 2) NOT NULL,
    effective_date DATE NOT NULL,
    payment_frequency VARCHAR(50) DEFAULT 'MONTHLY',
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);

INSERT INTO departments (
    department_name, 
    manager_name, 
    budget, 
    cost_center
) VALUES (
    'Human Resources', 
    'Alice Smith', 
    150000.00, 
    'CC-101'
);

INSERT INTO departments (
    department_name, 
    manager_name, 
    budget, 
    cost_center
) VALUES (
    'Engineering', 
    'Bob Jones', 
    1200000.00, 
    'CC-102'
);

INSERT INTO departments (
    department_name, 
    manager_name, 
    budget, 
    cost_center
) VALUES (
    'Marketing', 
    'Charlie Brown', 
    450000.00, 
    'CC-103'
);

INSERT INTO departments (
    department_name, 
    manager_name, 
    budget, 
    cost_center
) VALUES (
    'Sales', 
    'Diana Prince', 
    600000.00, 
    'CC-104'
);

INSERT INTO departments (
    department_name, 
    manager_name, 
    budget, 
    cost_center
) VALUES (
    'Finance', 
    'Evan Wright', 
    300000.00, 
    'CC-105'
);

INSERT INTO employees (
    first_name, 
    last_name, 
    email, 
    phone_number, 
    hire_date, 
    job_title, 
    department_id, 
    notes
) VALUES (
    'John', 
    'Doe', 
    'john.doe@company.local', 
    '555-0101', 
    '2020-01-15', 
    'Software Engineer', 
    2, 
    'Onboarding completed successfully'
);

INSERT INTO employees (
    first_name, 
    last_name, 
    email, 
    phone_number, 
    hire_date, 
    job_title, 
    department_id, 
    notes
) VALUES (
    'Jane', 
    'Smith', 
    'jane.smith@company.local', 
    '555-0102', 
    '2021-03-10', 
    'Senior Engineer', 
    2, 
    'Promoted in 2022'
);

INSERT INTO employees (
    first_name, 
    last_name, 
    email, 
    phone_number, 
    hire_date, 
    job_title, 
    department_id, 
    notes
) VALUES (
    'Michael', 
    'Johnson', 
    'michael.j@company.local', 
    '555-0103', 
    '2019-06-01', 
    'Engineering Manager', 
    2, 
    'Oversees team alpha and team beta'
);

INSERT INTO employees (
    first_name, 
    last_name, 
    email, 
    phone_number, 
    hire_date, 
    job_title, 
    department_id, 
    notes
) VALUES (
    'Emily', 
    'Davis', 
    'emily.d@company.local', 
    '555-0104', 
    '2022-08-22', 
    'HR Specialist', 
    1, 
    'Main point of contact for recruitment'
);

INSERT INTO employees (
    first_name, 
    last_name, 
    email, 
    phone_number, 
    hire_date, 
    job_title, 
    department_id, 
    notes
) VALUES (
    'David', 
    'Miller', 
    'david.m@company.local', 
    '555-0105', 
    '2020-11-05', 
    'Marketing Lead', 
    3, 
    'Coordinates external agency contracts'
);

INSERT INTO projects (
    project_name, 
    description, 
    start_date, 
    end_date, 
    estimated_budget, 
    status
) VALUES (
    'Project Alpha', 
    'Development of the new core API engine services', 
    '2023-01-10', 
    '2023-12-31', 
    500000.00, 
    'IN_PROGRESS'
);

INSERT INTO projects (
    project_name, 
    description, 
    start_date, 
    end_date, 
    estimated_budget, 
    status
) VALUES (
    'Project Beta', 
    'Redesign of the corporate website and customer portal branding', 
    '2023-04-01', 
    '2023-09-30', 
    120000.00, 
    'COMPLETED'
);

INSERT INTO projects (
    project_name, 
    description, 
    start_date, 
    end_date, 
    estimated_budget, 
    status
) VALUES (
    'Project Gamma', 
    'Migration of legacy storage systems to dedicated PostgreSQL cloud instances', 
    '2023-08-15', 
    '2024-06-30', 
    250000.00, 
    'IN_PROGRESS'
);

INSERT INTO employee_projects (
    employee_id, 
    project_id, 
    role_in_project, 
    hours_allocated
) VALUES (
    1, 
    1, 
    'Backend Developer', 
    40.00
);

INSERT INTO employee_projects (
    employee_id, 
    project_id, 
    role_in_project, 
    hours_allocated
) VALUES (
    2, 
    1, 
    'Technical Lead', 
    20.00
);

INSERT INTO employee_projects (
    employee_id, 
    project_id, 
    role_in_project, 
    hours_allocated
) VALUES (
    2, 
    3, 
    'Lead Architect', 
    20.00
);

INSERT INTO employee_projects (
    employee_id, 
    project_id, 
    role_in_project, 
    hours_allocated
) VALUES (
    3, 
    1, 
    'Project Sponsor', 
    5.00
);

INSERT INTO employee_projects (
    employee_id, 
    project_id, 
    role_in_project, 
    hours_allocated
) VALUES (
    5, 
    2, 
    'Marketing Coordinator', 
    30.00
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    1, 
    85000.00, 
    '2020-01-15', 
    'MONTHLY', 
    FALSE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    1, 
    92000.00, 
    '2021-01-15', 
    'MONTHLY', 
    FALSE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    1, 
    100000.00, 
    '2022-01-15', 
    'MONTHLY', 
    TRUE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    2, 
    120000.00, 
    '2021-03-10', 
    'MONTHLY', 
    FALSE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    2, 
    135000.00, 
    '2022-03-10', 
    'MONTHLY', 
    TRUE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    3, 
    150000.00, 
    '2019-06-01', 
    'MONTHLY', 
    TRUE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    4, 
    65000.00, 
    '2022-08-22', 
    'MONTHLY', 
    TRUE
);

INSERT INTO salaries (
    employee_id, 
    amount, 
    effective_date, 
    payment_frequency, 
    is_current
) VALUES (
    5, 
    78000.00, 
    '2020-11-05', 
    'MONTHLY', 
    TRUE
);

INSERT INTO audit_logs (
    table_name, 
    action_performed, 
    performed_by, 
    old_value, 
    new_value
) VALUES (
    'employees', 
    'INSERT', 
    'migration_system', 
    NULL, 
    'Employee John Doe added with ID 1'
);

INSERT INTO audit_logs (
    table_name, 
    action_performed, 
    performed_by, 
    old_value, 
    new_value
) VALUES (
    'salaries', 
    'UPDATE', 
    'migration_system', 
    'Salary ID 1: 85000', 
    'Salary ID 1 updated to 92000'
);

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_projects TO reporting_user;
GRANT SELECT ON salaries TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO application_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_developer;
GRANT SELECT ON salaries TO application_developer;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO application_developer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO application_developer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_developer;
GRANT USAGE, SELECT ON SEQUENCE salaries_salary_id_seq TO application_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO application_developer;