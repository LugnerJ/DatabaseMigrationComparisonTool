DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO readonly_user;

DROP TABLE IF EXISTS public.organizations CASCADE;
CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    country_code VARCHAR(2) NOT NULL,
    industry_type VARCHAR(100) NOT NULL,
    employee_count INTEGER NOT NULL
);

DROP TABLE IF EXISTS public.departments CASCADE;
CREATE TABLE public.departments (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, department_code)
);

DROP TABLE IF EXISTS public.employees CASCADE;
CREATE TABLE public.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
    department_id BIGINT NOT NULL REFERENCES public.departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) NOT NULL,
    salary NUMERIC(12,2) NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    date_of_birth DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS public.projects CASCADE;
CREATE TABLE public.projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(100) NOT NULL UNIQUE,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) NOT NULL,
    budget NUMERIC(15,2) NOT NULL,
    assigned_manager_id BIGINT REFERENCES public.employees(employee_id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS public.project_assignments CASCADE;
CREATE TABLE public.project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
    employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    assignment_date DATE NOT NULL,
    assignment_role VARCHAR(150) NOT NULL,
    hours_allocated NUMERIC(8,2) NOT NULL,
    assignment_status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

DROP TABLE IF EXISTS public.performance_reviews CASCADE;
CREATE TABLE public.performance_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    reviewer_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
    review_date DATE NOT NULL,
    overall_rating NUMERIC(3,1) NOT NULL,
    technical_skills_rating NUMERIC(3,1) NOT NULL,
    communication_rating NUMERIC(3,1) NOT NULL,
    teamwork_rating NUMERIC(3,1) NOT NULL,
    review_comments TEXT,
    review_status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS public.audit_logs CASCADE;
CREATE TABLE public.audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    user_performing_action VARCHAR(255) NOT NULL,
    action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    previous_values TEXT,
    new_values TEXT,
    change_description TEXT
);

DROP TABLE IF EXISTS public.system_configurations CASCADE;
CREATE TABLE public.system_configurations (
    config_id BIGSERIAL PRIMARY KEY,
    configuration_key VARCHAR(255) NOT NULL UNIQUE,
    configuration_value VARCHAR(1000) NOT NULL,
    configuration_type VARCHAR(50) NOT NULL,
    is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    last_modified TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_by VARCHAR(255) NOT NULL
);

CREATE INDEX idx_organizations_country ON public.organizations(country_code);
CREATE INDEX idx_organizations_active ON public.organizations(is_active);
CREATE INDEX idx_departments_org ON public.departments(organization_id);
CREATE INDEX idx_employees_org ON public.employees(organization_id);
CREATE INDEX idx_employees_dept ON public.employees(department_id);
CREATE INDEX idx_employees_email ON public.employees(email_address);
CREATE INDEX idx_projects_org ON public.projects(organization_id);
CREATE INDEX idx_projects_status ON public.projects(project_status);
CREATE INDEX idx_project_assignments_project ON public.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON public.project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee ON public.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer ON public.performance_reviews(reviewer_id);
CREATE INDEX idx_audit_logs_timestamp ON public.audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table ON public.audit_logs(table_name);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON public.organizations, public.departments, public.employees, public.projects, public.project_assignments, public.performance_reviews TO app_user;
GRANT SELECT, INSERT, UPDATE ON public.audit_logs TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON public.organizations, public.departments, public.employees, public.projects, public.project_assignments, public.performance_reviews, public.system_configurations, public.audit_logs TO readonly_user;

INSERT INTO public.organizations (organization_name, organization_code, country_code, industry_type, employee_count) 
VALUES 
    ('TechCore Solutions', 'TCS001', 'US', 'Information Technology', 450),
    ('Global Finance Partners', 'GFP001', 'UK', 'Financial Services', 320),
    ('Green Energy Systems', 'GES001', 'DE', 'Renewable Energy', 180);

INSERT INTO public.departments (organization_id, department_name, department_code, manager_name, budget_allocation) 
VALUES 
    (1, 'Software Development', 'SD001', 'John Smith', 500000.00),
    (1, 'Quality Assurance', 'QA001', 'Sarah Johnson', 250000.00),
    (1, 'DevOps Infrastructure', 'DI001', 'Michael Chen', 300000.00),
    (2, 'Investment Banking', 'IB001', 'Robert Williams', 750000.00),
    (2, 'Risk Management', 'RM001', 'Emma Rodriguez', 400000.00),
    (3, 'Research and Development', 'RD001', 'Klaus Mueller', 350000.00);

INSERT INTO public.employees (organization_id, department_id, first_name, last_name, email_address, phone_number, hire_date, employment_status, salary, job_title, date_of_birth) 
VALUES 
    (1, 1, 'Alice', 'Thompson', 'alice.thompson@techcore.com', '+1-555-0101', '2020-03-15', 'Active', 95000.00, 'Senior Software Engineer', '1988-07-22'),
    (1, 1, 'David', 'Kumar', 'david.kumar@techcore.com', '+1-555-0102', '2021-06-01', 'Active', 75000.00, 'Junior Software Engineer', '1995-11-10'),
    (1, 2, 'Lisa', 'Martinez', 'lisa.martinez@techcore.com', '+1-555-0103', '2019-09-20', 'Active', 65000.00, 'QA Engineer', '1992-02-14'),
    (1, 3, 'James', 'Patterson', 'james.patterson@techcore.com', '+1-555-0104', '2020-01-10', 'Active', 85000.00, 'DevOps Engineer', '1990-05-30'),
    (2, 4, 'Catherine', 'O''Brien', 'catherine.obrien@globalfinance.com', '+44-20-7946-0958', '2018-04-05', 'Active', 120000.00, 'Senior Investment Banker', '1985-09-18'),
    (2, 5, 'Thomas', 'Anderson', 'thomas.anderson@globalfinance.com', '+44-20-7946-0959', '2021-02-15', 'Active', 95000.00, 'Risk Analyst', '1993-12-25');

INSERT INTO public.projects (organization_id, project_name, project_code, project_description, start_date, end_date, project_status, budget, assigned_manager_id) 
VALUES 
    (1, 'Cloud Migration Initiative', 'CMI001', 'Migrate legacy systems to cloud infrastructure with comprehensive planning', '2023-01-15', '2024-06-30', 'In Progress', 250000.00, 1),
    (1, 'Mobile App Development', 'MAD001', 'Develop cross-platform mobile application for enterprise use', '2023-06-01', '2024-12-31', 'In Progress', 180000.00, 2),
    (2, 'Blockchain Integration', 'BLI001', 'Integrate blockchain technology for transactions and settlements', '2023-09-01', '2024-09-30', 'Planning', 500000.00, 5);

INSERT INTO public.project_assignments (project_id, employee_id, assignment_date, assignment_role, hours_allocated, assignment_status) 
VALUES 
    (1, 1, '2023-01-15', 'Technical Lead', 40.00, 'Active'),
    (1, 2, '2023-01-15', 'Developer', 35.00, 'Active'),
    (1, 4, '2023-01-15', 'Infrastructure Specialist', 30.00, 'Active'),
    (2, 1, '2023-06-01', 'Senior Developer', 30.00, 'Active'),
    (2, 2, '2023-06-01', 'Mobile Developer', 40.00, 'Active'),
    (2, 3, '2023-06-01', 'QA Lead', 35.00, 'Active');

INSERT INTO public.performance_reviews (employee_id, reviewer_id, review_date, overall_rating, technical_skills_rating, communication_rating, teamwork_rating, review_comments, review_status) 
VALUES 
    (2, 1, '2023-12-15', 4.2, 4.5, 3.8, 4.0, 'David shows great potential and has been delivering quality code consistently while maintaining high professional standards.', 'Completed'),
    (3, 1, '2023-12-15', 3.9, 4.0, 3.7, 3.9, 'Lisa has been an effective QA engineer with strong attention to detail and comprehensive test coverage approach.', 'Completed'),
    (4, 1, '2023-12-15', 4.5, 4.7, 4.3, 4.4, 'James has demonstrated exceptional problem-solving skills in infrastructure management and system optimization.', 'Completed');

INSERT INTO public.system_configurations (configuration_key, configuration_value, configuration_type, is_sensitive, modified_by) 
VALUES 
    ('app_version', '2.5.1', 'Version', FALSE, 'system_admin'),
    ('max_upload_size_mb', '500', 'Setting', FALSE, 'system_admin'),
    ('database_backup_schedule', '0 2 * * *', 'Schedule', FALSE, 'system_admin'),
    ('api_rate_limit', '1000', 'Security', FALSE, 'system_admin'),
    ('smtp_password', 'encrypted_value_here', 'Credential', TRUE, 'system_admin'),
    ('session_timeout_minutes', '30', 'Security', FALSE, 'system_admin'),
    ('max_concurrent_connections', '100', 'Performance', FALSE, 'system_admin'),
    ('enable_audit_logging', 'true', 'Feature', FALSE, 'system_admin');

COMMIT;