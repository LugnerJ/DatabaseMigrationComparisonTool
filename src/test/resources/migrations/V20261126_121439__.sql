DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS industry_sectors;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS system_admin_user;

CREATE TABLE industry_sectors (
    sector_id INTEGER PRIMARY KEY,
    sector_name VARCHAR(255) NOT NULL,
    growth_index NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    sector_id INTEGER REFERENCES industry_sectors(sector_id),
    budget_allocation NUMERIC(15, 2),
    operational_status VARCHAR(50)
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    hire_date DATE,
    base_salary NUMERIC(15, 2),
    is_contractor BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    completion_percentage INTEGER,
    priority_level VARCHAR(20)
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_description TEXT,
    actor_username VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    severity_level INTEGER
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON industry_sectors TO data_analyst_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON employee_performance TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO system_admin_user;

ALTER TABLE industry_sectors ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE industry_sectors ADD COLUMN audit_tag VARCHAR(50);
ALTER TABLE industry_sectors ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE industry_sectors ADD COLUMN risk_profile VARCHAR(50);
ALTER TABLE industry_sectors ADD COLUMN compliance_status VARCHAR(50);

ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE company_departments ADD COLUMN current_headcount INTEGER;

ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN address_line_1 TEXT;
ALTER TABLE employee_records ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN state VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN zip_code VARCHAR(20);

ALTER TABLE employee_performance ADD COLUMN training_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_eligible BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_evaluation_text TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_status VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN budget_utilized NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_high_priority BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);

ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE system_audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_audit_logs ADD COLUMN response_code INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN execution_time_ms INTEGER;

INSERT INTO industry_sectors (sector_id, sector_name, growth_index) VALUES (1, 'Technology', 12.50);
INSERT INTO industry_sectors (sector_id, sector_name, growth_index) VALUES (2, 'Finance', 8.20);
INSERT INTO company_departments (dept_id, dept_name, sector_id, budget_allocation) VALUES (101, 'Engineering', 1, 500000.00);
INSERT INTO company_departments (dept_id, dept_name, sector_id, budget_allocation) VALUES (102, 'Accounting', 2, 300000.00);

ALTER TABLE industry_sectors ALTER COLUMN sector_name SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_records ALTER COLUMN email SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN completion_percentage SET DEFAULT 0;

ALTER TABLE industry_sectors RENAME COLUMN sector_name TO industry_label;
ALTER TABLE company_departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE employee_records RENAME COLUMN hire_date TO date_of_hiring;
ALTER TABLE employee_performance RENAME COLUMN comments TO feedback_notes;
ALTER TABLE project_assignments RENAME COLUMN project_name TO project_title;

ALTER TABLE industry_sectors RENAME COLUMN industry_label TO sector_name;
ALTER TABLE company_departments RENAME COLUMN department_label TO dept_name;
ALTER TABLE employee_records RENAME COLUMN date_of_hiring TO hire_date;
ALTER TABLE employee_performance RENAME COLUMN feedback_notes TO comments;
ALTER TABLE project_assignments RENAME COLUMN project_title TO project_name;

COMMENT ON TABLE employee_records IS 'Main repository for employee data';
COMMENT ON COLUMN employee_records.email IS 'Primary contact address';
COMMENT ON TABLE system_audit_logs IS 'System activity tracing';
COMMENT ON TABLE project_assignments IS 'Mapping of staff to active projects';
COMMENT ON COLUMN project_assignments.completion_percentage IS 'Progress tracking field';