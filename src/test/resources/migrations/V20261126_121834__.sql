DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS departmental_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS staff_members;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    site_name VARCHAR(255) NOT NULL,
    city_name VARCHAR(100),
    floor_count INTEGER DEFAULT 1,
    max_capacity INTEGER
);

CREATE TABLE staff_members (
    staff_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    base_salary NUMERIC(15, 2),
    location_ref INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE company_projects (
    project_code VARCHAR(50) PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    estimated_budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departmental_resources (
    resource_id INTEGER PRIMARY KEY,
    item_description TEXT,
    acquisition_date DATE,
    assigned_location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employee_performance_metrics (
    metric_id INTEGER PRIMARY KEY,
    staff_ref INTEGER REFERENCES staff_members(staff_id),
    review_date DATE,
    quality_score INTEGER,
    efficiency_score INTEGER,
    feedback_notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    staff_ref INTEGER REFERENCES staff_members(staff_id),
    project_ref VARCHAR(50) REFERENCES company_projects(project_code),
    allocation_percentage NUMERIC(5, 2),
    role_description VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON office_locations TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON staff_members TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON company_projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departmental_resources TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE office_locations TO manager_user;
GRANT ALL PRIVILEGES ON TABLE staff_members TO manager_user;
GRANT ALL PRIVILEGES ON TABLE company_projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE departmental_resources TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employee_performance_metrics TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;

ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE staff_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE staff_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE staff_members ADD COLUMN last_login TIMESTAMP;
ALTER TABLE staff_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE company_projects ADD COLUMN priority_level INTEGER;
ALTER TABLE company_projects ADD COLUMN department_owner VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN total_hours_forecasted INTEGER;
ALTER TABLE company_projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN completion_deadline DATE;
ALTER TABLE departmental_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE departmental_resources ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE departmental_resources ADD COLUMN last_maintenance_date DATE;
ALTER TABLE departmental_resources ADD COLUMN current_user_id INTEGER;
ALTER TABLE departmental_resources ADD COLUMN purchase_cost NUMERIC(15, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN mentor_staff_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN management_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN entry_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN primary_responsibility TEXT;
ALTER TABLE project_assignments ADD COLUMN secondary_responsibility TEXT;
ALTER TABLE project_assignments ADD COLUMN work_from_home_allowed BOOLEAN;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN building_owner_name VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN lease_expiration_date DATE;