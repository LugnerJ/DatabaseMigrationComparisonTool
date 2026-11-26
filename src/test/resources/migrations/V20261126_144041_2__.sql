DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    role_type VARCHAR(50),
    is_fulltime BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    description TEXT,
    owner_id INT REFERENCES employees(id),
    department_id INT REFERENCES departments(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    percentage_allocation INT
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000, 'Building E');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_type) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_type) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_type) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-06-10', 70000, 'Admin');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_type) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 3, '2022-09-05', 65000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_type) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, '2023-01-20', 75000, 'Sales Rep');
INSERT INTO projects (title, start_date, end_date, status, priority, description, owner_id, department_id) VALUES ('Alpha System', '2024-01-01', '2024-12-31', 'In Progress', 1, 'Core infrastructure upgrade', 2, 1);
INSERT INTO projects (title, start_date, end_date, status, priority, description, owner_id, department_id) VALUES ('Beta Campaign', '2024-02-01', '2024-06-01', 'Planned', 2, 'Spring marketing push', 4, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, notes) VALUES (1, 'Database Schema Design', 1, '2024-02-15', 40, 35, 'Primary schema design');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, notes) VALUES (1, 'API Documentation', 2, '2024-03-01', 20, 15, 'Drafting initial docs');
INSERT INTO project_assignments (employee_id, project_id, role_in_project, percentage_allocation) VALUES (1, 1, 'Frontend Dev', 50);
INSERT INTO project_assignments (employee_id, project_id, role_in_project, percentage_allocation) VALUES (2, 1, 'Team Lead', 100);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level INT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(2000);
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_in_project TYPE VARCHAR(150);
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE departments ADD COLUMN last_audited DATE;
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN is_decommissioned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_logged INT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_assignments ADD COLUMN remote_work_permitted BOOLEAN;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN manager_approval_date DATE;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE departments ADD COLUMN primary_location_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN corporate_entity_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN iteration_number INT;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN security_token_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE departments ADD COLUMN safety_rating INT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);