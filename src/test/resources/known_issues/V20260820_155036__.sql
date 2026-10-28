DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_definitions;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_divisions;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS operations_manager;
DROP USER IF EXISTS data_administrator;

CREATE TABLE company_divisions (division_id SERIAL PRIMARY KEY, division_name VARCHAR(255) NOT NULL UNIQUE, division_code VARCHAR(50) NOT NULL UNIQUE, established_date DATE NOT NULL, budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation > 0), manager_contact VARCHAR(255), description TEXT, is_active BOOLEAN DEFAULT true, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE employee_records (employee_id SERIAL PRIMARY KEY, division_id INTEGER NOT NULL REFERENCES company_divisions(division_id) ON DELETE RESTRICT, first_name VARCHAR(100) NOT NULL, last_name VARCHAR(100) NOT NULL, email_address VARCHAR(255) NOT NULL UNIQUE, phone_number VARCHAR(20), job_title VARCHAR(150) NOT NULL, salary_amount NUMERIC(12, 2) NOT NULL CHECK (salary_amount >= 0), employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE', hire_date DATE NOT NULL, termination_date DATE, department_assignment VARCHAR(100), performance_rating NUMERIC(3, 1) CHECK (performance_rating >= 1 AND performance_rating <= 5), manager_id INTEGER REFERENCES employee_records(employee_id) ON DELETE RESTRICT, date_of_birth DATE, is_full_time BOOLEAN DEFAULT true, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE department_budgets (budget_id SERIAL PRIMARY KEY, division_id INTEGER NOT NULL REFERENCES company_divisions(division_id) ON DELETE RESTRICT, budget_year INTEGER NOT NULL CHECK (budget_year >= 2020 AND budget_year <= 2099), allocated_amount NUMERIC(15, 2) NOT NULL CHECK (allocated_amount > 0), spent_amount NUMERIC(15, 2) NOT NULL DEFAULT 0 CHECK (spent_amount >= 0), remaining_amount NUMERIC(15, 2), budget_status VARCHAR(50) NOT NULL DEFAULT 'PENDING', approval_date TIMESTAMP, approved_by_employee_id INTEGER REFERENCES employee_records(employee_id) ON DELETE RESTRICT, budget_notes TEXT, contingency_percentage NUMERIC(5, 2) DEFAULT 5.00, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, UNIQUE(division_id, budget_year));

CREATE TABLE role_definitions (role_id SERIAL PRIMARY KEY, role_name VARCHAR(100) NOT NULL UNIQUE, role_description TEXT, permission_level INTEGER NOT NULL CHECK (permission_level >= 0 AND permission_level <= 100), is_system_role BOOLEAN DEFAULT false, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE user_permissions (permission_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT, role_id INTEGER NOT NULL REFERENCES role_definitions(role_id) ON DELETE RESTRICT, permission_level INTEGER NOT NULL CHECK (permission_level >= 0 AND permission_level <= 100), access_start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, access_end_date TIMESTAMP, can_read BOOLEAN DEFAULT false, can_write BOOLEAN DEFAULT false, can_delete BOOLEAN DEFAULT false, can_execute BOOLEAN DEFAULT false, can_grant_permissions BOOLEAN DEFAULT false, is_temporary BOOLEAN DEFAULT false, temporary_reason VARCHAR(255), approval_date TIMESTAMP, approved_by_employee_id INTEGER REFERENCES employee_records(employee_id) ON DELETE RESTRICT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, UNIQUE(employee_id, role_id));

CREATE TABLE audit_logs (log_id BIGSERIAL PRIMARY KEY, user_employee_id INTEGER REFERENCES employee_records(employee_id) ON DELETE RESTRICT, action_type VARCHAR(100) NOT NULL, affected_table_name VARCHAR(100) NOT NULL, affected_record_id INTEGER, old_values TEXT, new_values TEXT, change_description TEXT, ip_address VARCHAR(45), session_identifier VARCHAR(255), transaction_id BIGINT, action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP, audit_status VARCHAR(50) DEFAULT 'RECORDED', severity_level VARCHAR(50) DEFAULT 'INFO', was_successful BOOLEAN DEFAULT true, error_message TEXT);

CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER operations_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_administrator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO analytics_user, operations_manager, data_administrator;

GRANT SELECT ON company_divisions, employee_records, department_budgets, role_definitions, user_permissions, audit_logs TO analytics_user;

GRANT SELECT, INSERT, UPDATE ON company_divisions, employee_records, department_budgets TO operations_manager;

GRANT SELECT, INSERT, UPDATE, DELETE ON company_divisions, employee_records, department_budgets, role_definitions, user_permissions, audit_logs TO data_administrator;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analytics_user, operations_manager, data_administrator;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO data_administrator;

INSERT INTO role_definitions (role_name, role_description, permission_level, is_system_role) VALUES ('System Administrator', 'Full access to all system resources and configurations', 100, true), ('Data Analyst', 'Read-only access to business data for analysis purposes', 50, true), ('Operations Manager', 'Management and oversight of departmental operations', 75, false), ('Human Resources Officer', 'Management of employee records and personnel data', 65, false), ('Finance Controller', 'Access and management of financial and budget data', 80, false), ('Junior Employee', 'Basic access to required work resources', 20, false);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_budget_division_year ON department_budgets(division_id, budget_year);
CREATE INDEX idx_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_table_record ON audit_logs(affected_table_name, affected_record_id);