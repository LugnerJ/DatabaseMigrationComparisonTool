DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS company_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_roles (
    role_id SERIAL PRIMARY KEY,
    role_title VARCHAR(50) NOT NULL,
    base_salary_min NUMERIC(15, 2),
    base_salary_max NUMERIC(15, 2),
    seniority_level INTEGER,
    benefits_package TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(20),
    head_of_department VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    location_id INTEGER REFERENCES office_locations(location_id),
    employment_status VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(50),
    asset_tag VARCHAR(50),
    acquisition_date DATE,
    maintenance_status VARCHAR(50)
);

CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_period_start DATE,
    review_period_end DATE,
    technical_score INTEGER,
    leadership_score INTEGER,
    communication_score INTEGER,
    overall_rating NUMERIC(3, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO manager_user;
GRANT SELECT ON office_locations TO manager_user;
GRANT SELECT ON company_roles TO manager_user;
GRANT SELECT ON department_resources TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON company_projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance_metrics TO analyst_user;
GRANT SELECT ON departments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN system_access_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE company_projects ADD COLUMN external_client_name VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN primary_technology_stack VARCHAR(200);
ALTER TABLE company_projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN requires_certification BOOLEAN;
ALTER TABLE company_roles ADD COLUMN travel_required BOOLEAN;
ALTER TABLE company_roles ADD COLUMN standard_working_hours INTEGER;
ALTER TABLE department_resources ADD COLUMN depreciation_rate_annual NUMERIC(5, 4);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN last_service_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN feedback_notes TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN reviewer_employee_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN is_finalized BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2)