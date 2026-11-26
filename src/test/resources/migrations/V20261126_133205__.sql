DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    priority SMALLINT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    created_by VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_code VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    last_modified_by VARCHAR(100)
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 1500000.00, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 60000, 'HR Coordinator');
INSERT INTO tasks (employee_id, title, description, priority, status) VALUES (1, 'Database Design', 'Draft initial schema', 1, 'In Progress');
INSERT INTO tasks (employee_id, title, description, priority, status) VALUES (2, 'API Integration', 'Connect internal API', 2, 'Pending');
INSERT INTO tasks (employee_id, title, description, priority, status) VALUES (3, 'Policy Review', 'Update staff handbook', 3, 'Open');
INSERT INTO project_assignments (employee_id, project_code, allocation_percentage, role_description) VALUES (1, 'PROJ001', 100, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_code, allocation_percentage, role_description) VALUES (2, 'PROJ001', 50, 'Support Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_details TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_override NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN sign_off_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN project_management_methodology VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_facing_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN holiday_schedule_id INTEGER;
ALTER TABLE departments ADD COLUMN archive_retention_years INTEGER;
ALTER TABLE departments ADD COLUMN data_security_level INTEGER;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;