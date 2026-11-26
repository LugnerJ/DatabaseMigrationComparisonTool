DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    role_clearance_level INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    operational_year INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    role_id INTEGER REFERENCES company_roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    performance_score FLOAT8,
    last_login TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(50),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percentage INTEGER,
    priority_status VARCHAR(20),
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON company_roles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON company_roles TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO company_roles (role_id, role_name, role_clearance_level) VALUES (1, 'Admin', 5), (2, 'Manager', 3), (3, 'Junior Analyst', 1);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation, operational_year) VALUES (10, 'Engineering', 'Building A', 500000.00, 2023), (20, 'Human Resources', 'Building B', 150000.00, 2023);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, hire_date, salary_grade, performance_score) VALUES (1001, 'Alice', 'Smith', 'alice@example.com', 1, 10, '2020-01-15', 10, 4.8), (1002, 'Bob', 'Jones', 'bob@example.com', 2, 20, '2021-03-22', 8, 4.2), (1003, 'Charlie', 'Brown', 'charlie@example.com', 3, 10, '2023-06-01', 5, 3.9);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, assignment_start, assignment_end, allocation_percentage, priority_status) VALUES (1, 1001, 'PRJ-001', '2023-01-01', '2024-01-01', 100, 'High'), (2, 1002, 'PRJ-002', '2023-02-01', '2023-12-31', 50, 'Medium'), (3, 1003, 'PRJ-001', '2023-06-01', '2024-06-01', 80, 'Low');
ALTER TABLE company_roles ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE company_roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN performance_score SET DEFAULT 0.0;
ALTER TABLE project_assignments ALTER COLUMN priority_status SET DEFAULT 'Low';
ALTER TABLE company_roles ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN budget_limit NUMERIC(12, 2);
ALTER TABLE company_roles ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN owner_id INTEGER;
ALTER TABLE company_roles ADD COLUMN department_access_level INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage FLOAT8 DEFAULT 0.0;
ALTER TABLE company_roles ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE project_assignments ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE company_roles ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE company_roles ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN suite_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN address_line1 TEXT;
ALTER TABLE project_assignments ADD COLUMN kpi_target_value NUMERIC(10, 2);
ALTER TABLE company_roles ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line2 TEXT;
ALTER TABLE project_assignments ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_cycle_months INTEGER DEFAULT 6;
ALTER TABLE company_roles ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN source_funding_id VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_available BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE company_roles ADD COLUMN security_clearance_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_id VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN role_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN final_delivery_date DATE;
ALTER TABLE company_roles ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN utility_grid_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_path TEXT;
ALTER TABLE company_roles ADD COLUMN is_system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN weather_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN cloud_infrastructure_id VARCHAR(100);
ALTER TABLE company_roles ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN fiber_optic_available BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN version_number VARCHAR(10);
ALTER TABLE company_roles ADD COLUMN access_time_start TIME;
ALTER TABLE departments ADD COLUMN generator_capacity_kw NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN access_time_end TIME;
ALTER TABLE departments ADD COLUMN water_usage_limit_gal INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_id VARCHAR(50)