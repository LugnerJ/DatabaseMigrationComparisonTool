DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS system_admin_user;

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_description VARCHAR(255)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO system_admin_user;

INSERT INTO departments (name, budget, location, established_date, manager_name) VALUES ('Engineering', 500000.00, 'New York', '2020-01-01', 'Alice Smith');
INSERT INTO departments (name, budget, location, established_date, manager_name) VALUES ('Human Resources', 150000.00, 'London', '2019-05-15', 'Bob Jones');
INSERT INTO departments (name, budget, location, established_date, manager_name) VALUES ('Marketing', 300000.00, 'Berlin', '2021-03-10', 'Charlie Brown');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Sam', 'Smith', 'sam.smith@corp.com', 60000, 2);

INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Apollo', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Zeus', '2023-06-01', '2024-06-01', 'Planning', 1);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Migration', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'API Design', 2, 2);

INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Server Rack', 5);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Workstation', 20);

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Very good performance');

INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_description) VALUES (1, 1, 40, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, role_description) VALUES (2, 1, 30, 'System Architect');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employee_performance ALTER COLUMN review_date SET DEFAULT CURRENT_DATE;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE employee_performance ALTER COLUMN comments TYPE VARCHAR(1000);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN headquarters_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE department_resources ADD COLUMN maintenance_schedule_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE department_resources ADD COLUMN warehouse_location VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurring_task BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_area_sqft INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN depreciation_rate_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_info TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_task BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN training_requirements TEXT;
ALTER TABLE department_resources ADD COLUMN item_condition VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN inspection_date DATE;
ALTER TABLE project_assignments ADD COLUMN primary_role_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_group_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN zone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_status_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link VARCHAR(500);
ALTER TABLE employee_performance ADD COLUMN review_type VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN acquisition_cost NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE