DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_roles;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    priority_level VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    role_in_project VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE company_roles TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON TABLE company_roles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO manager_user;

INSERT INTO company_roles (role_id, role_name, access_level) VALUES (1, 'Junior Developer', 1);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (2, 'Senior Developer', 2);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (3, 'Manager', 3);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (4, 'Executive', 4);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (5, 'Intern', 1);

INSERT INTO departments (dept_id, dept_name, location, budget, head_of_dept) VALUES (101, 'Engineering', 'Building A', 5000000.00, 'Alice Smith');
INSERT INTO departments (dept_id, dept_name, location, budget, head_of_dept) VALUES (102, 'Sales', 'Building B', 2500000.00, 'Bob Jones');
INSERT INTO departments (dept_id, dept_name, location, budget, head_of_dept) VALUES (103, 'Marketing', 'Building C', 1500000.00, 'Charlie Brown');

INSERT INTO projects (project_id, project_name, start_date, estimated_cost, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', 100000.00, 'High');
INSERT INTO projects (project_id, project_name, start_date, estimated_cost, priority_level) VALUES (5002, 'Mobile App Refactor', '2023-03-15', 75000.00, 'Medium');
INSERT INTO projects (project_id, project_name, start_date, estimated_cost, priority_level) VALUES (5003, 'Internal Portal', '2023-06-01', 50000.00, 'Low');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 101, 2, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 102, 3, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) VALUES (3, 'Sam', 'Wilson', 'swilson@corp.com', 101, 1, 65000.00);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, hours_allocated, role_in_project) VALUES (1, 1, 5001, 160, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, hours_allocated, role_in_project) VALUES (2, 3, 5001, 80, 'Contributor');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, hours_allocated, role_in_project) VALUES (3, 2, 5002, 40, 'Overseer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE company_roles ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN milestone_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 'Medium';
ALTER TABLE departments RENAME COLUMN location TO building_location;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE project_assignments RENAME COLUMN role_in_project TO task_role;
ALTER TABLE projects ADD COLUMN budget_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE company_roles ADD COLUMN salary_range_min NUMERIC(12,2);
ALTER TABLE company_roles ADD COLUMN salary_range_max NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE company_roles ADD COLUMN is_managerial BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_order INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN global_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE company_roles ADD COLUMN min_years_experience INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_vendor VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE departments ADD COLUMN maintenance_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN final_evaluation_date DATE;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN benefits_package_id INTEGER;
ALTER TABLE departments ADD COLUMN public_facing_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN extra_comment TEXT;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN bonus_percentage_max NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN internal_ticket_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_value_proposition TEXT;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_directory_guid UUID;
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_automated_billing BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN service_level_agreement_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE employees ADD COLUMN personal_web_page VARCHAR(255);
ALTER TABLE projects ADD COLUMN uptime_requirement_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN disability_status_disclosed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_man_hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_project_wiki VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN software_license_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN database_schema_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN release_schedule_cadence VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN support_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN product_roadmap_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN performance_benchmark_id VARCHAR(50)