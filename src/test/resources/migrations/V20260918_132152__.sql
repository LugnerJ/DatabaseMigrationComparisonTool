DROP ROLE IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    operation_type VARCHAR(32) NOT NULL,
    record_id INTEGER NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(128) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_info TEXT DEFAULT (version() || ' - ' || current_database())
);

DROP TABLE IF EXISTS address CASCADE;
CREATE TABLE address (
    address_id SERIAL PRIMARY KEY,
    street_name VARCHAR(255) NOT NULL,
    building_number VARCHAR(32) NOT NULL,
    postal_code VARCHAR(16) NOT NULL,
    city_name VARCHAR(128) NOT NULL,
    country_name VARCHAR(128) NOT NULL,
    is_primary BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata TEXT
);

DROP TABLE IF EXISTS company_department CASCADE;
CREATE TABLE company_department (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(64) UNIQUE NOT NULL,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    founding_date DATE DEFAULT CURRENT_DATE,
    description TEXT,
    head_count INTEGER DEFAULT 0
);

DROP TABLE IF EXISTS employee CASCADE;
CREATE TABLE employee (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_department(department_id),
    address_id INTEGER REFERENCES address(address_id),
    first_name VARCHAR(128) NOT NULL,
    last_name VARCHAR(128) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    employment_status VARCHAR(64) DEFAULT 'PROBATION',
    salary_amount NUMERIC(12, 2) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    date_of_birth DATE NOT NULL,
    bio_text TEXT,
    performance_rating SMALLINT DEFAULT 3,
    weekly_hours NUMERIC(4, 1) DEFAULT 40.0,
    is_manager BOOLEAN DEFAULT FALSE,
    skills_list TEXT[] DEFAULT ARRAY[]::TEXT[],
    preferences_record TEXT,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT chk_salary CHECK (salary_amount >= 0.00)
);

DROP TABLE IF EXISTS project CASCADE;
CREATE TABLE project (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(64) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    client_name VARCHAR(255) NOT NULL,
    allocated_budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(64) DEFAULT 'PLANNING',
    priority_level SMALLINT DEFAULT 1,
    project_description TEXT,
    risk_assessment TEXT,
    completion_percentage NUMERIC(5, 2) DEFAULT 0.00
);

DROP TABLE IF EXISTS timesheet CASCADE;
CREATE TABLE timesheet (
    timesheet_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee(employee_id),
    project_id INTEGER REFERENCES project(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) NOT NULL,
    task_description TEXT NOT NULL,
    is_billable BOOLEAN DEFAULT TRUE,
    hourly_rate NUMERIC(8, 2) DEFAULT 50.00,
    approval_status VARCHAR(32) DEFAULT 'PENDING',
    submitted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(128),
    internal_notes TEXT
);

DROP TABLE IF EXISTS system_configuration CASCADE;
CREATE TABLE system_configuration (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(128) UNIQUE NOT NULL,
    config_value TEXT NOT NULL,
    is_encrypted BOOLEAN DEFAULT FALSE,
    description TEXT,
    last_modified TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_by VARCHAR(128) DEFAULT CURRENT_USER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO system_configuration (config_key, config_value, description) 
VALUES ('MAINTENANCE_MODE', 'false', 'Indicates if the system is currently under maintenance mode for deployments.');

INSERT INTO system_configuration (config_key, config_value, description) 
VALUES ('DEFAULT_CURRENCY', 'USD', 'The base currency used for financial calculations across projects.');

INSERT INTO system_configuration (config_key, config_value, description) 
VALUES ('MAX_LOGIN_ATTEMPTS', '5', 'Maximum number of failed login attempts before account locking.');

INSERT INTO company_department (department_code, department_name, budget, description, head_count) 
VALUES ('ENG-01', 'Core Engineering', 1500000.00, 'Responsible for core product development and backend services architecture.', 12);

INSERT INTO company_department (department_code, department_name, budget, description, head_count) 
VALUES ('MKT-01', 'Global Marketing', 800000.00, 'Handles public relations, advertising campaigns, and market research.', 6);

INSERT INTO company_department (department_code, department_name, budget, description, head_count) 
VALUES ('HR-01', 'Human Resources', 450000.00, 'Recruitment, employee relations, payroll, and benefits management.', 4);

INSERT INTO address (street_name, building_number, postal_code, city_name, country_name, metadata) 
VALUES ('Tech Boulevard', '100', '94016', 'San Francisco', 'United States', 'Headquarters building');

INSERT INTO address (street_name, building_number, postal_code, city_name, country_name, metadata) 
VALUES ('Innovation Way', '42B', '10115', 'Berlin', 'Germany', 'European Branch office');

INSERT INTO employee (department_id, address_id, first_name, last_name, email_address, employment_status, salary_amount, hire_date, date_of_birth, bio_text, performance_rating, weekly_hours, is_manager, skills_list) 
VALUES (1, 1, 'Alice', 'Smith', 'alice.smith@example.com', 'ACTIVE', 125000.00, '2021-03-15', '1990-05-12', 'Senior backend engineer with distributed systems expertise.', 5, 40.0, TRUE, ARRAY['Java', 'PostgreSQL', 'Docker', 'Kubernetes']);

INSERT INTO employee (department_id, address_id, first_name, last_name, email_address, employment_status, salary_amount, hire_date, date_of_birth, bio_text, performance_rating, weekly_hours, is_manager, skills_list) 
VALUES (1, 2, 'Bob', 'Johnson', 'bob.johnson@example.com', 'ACTIVE', 95000.00, '2022-07-01', '1993-11-20', 'Full stack developer focusing on web technologies and UI/UX.', 4, 40.0, FALSE, ARRAY['JavaScript', 'TypeScript', 'React', 'Node.js']);

INSERT INTO project (project_code, project_name, client_name, allocated_budget, start_date, end_date, project_status, priority_level, project_description, risk_assessment, completion_percentage) 
VALUES ('PRJ-ALPHA', 'Cloud Migration Initiative', 'Internal Operations', 350000.00, '2023-01-10', '2023-12-31', 'IN_PROGRESS', 3, 'Migrating legacy on-premise servers to cloud infrastructure provider.', 'Medium risk regarding data consistency and downtime.', 65.50);

INSERT INTO project (project_code, project_name, client_name, allocated_budget, start_date, end_date, project_status, priority_level, project_description, risk_assessment, completion_percentage) 
VALUES ('PRJ-BETA', 'Customer Portal Redesign', 'Acme Corporation', 180000.00, '2023-05-01', '2023-10-15', 'COMPLETED', 2, 'Complete overhaul of customer facing dashboard and reporting tools.', 'Low risk, standard frontend integration.', 100.00);

INSERT INTO timesheet (employee_id, project_id, work_date, hours_worked, task_description, is_billable, hourly_rate, approval_status, internal_notes) 
VALUES (1, 1, '2023-06-01', 8.0, 'Setup database cluster and replication nodes.', TRUE, 75.00, 'APPROVED', 'Completed ahead of schedule.');

INSERT INTO timesheet (employee_id, project_id, work_date, hours_worked, task_description, is_billable, hourly_rate, approval_status, internal_notes) 
VALUES (2, 2, '2023-06-02', 7.5, 'Implemented user authentication flows.', TRUE, 65.00, 'APPROVED', 'Code reviewed by team lead.');

INSERT INTO audit_log (table_name, operation_type, record_id, old_data, new_data, performed_by) 
VALUES ('employee', 'INSERT', 1, NULL, '{"employee_id": 1, "first_name": "Alice", "last_name": "Smith"}', 'migration_runner');

INSERT INTO audit_log (table_name, operation_type, record_id, old_data, new_data, performed_by) 
VALUES ('employee', 'INSERT', 2, NULL, '{"employee_id": 2, "first_name": "Bob", "last_name": "Johnson"}', 'migration_runner')