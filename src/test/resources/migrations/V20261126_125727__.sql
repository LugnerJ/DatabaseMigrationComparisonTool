DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    emergency_contact_phone VARCHAR(50),
    home_address TEXT,
    date_of_birth DATE,
    tax_id_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    total_estimated_hours INTEGER,
    client_name VARCHAR(255),
    contract_number VARCHAR(100)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    assigned_role VARCHAR(100),
    allocation_percentage INTEGER,
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_employee_id INTEGER REFERENCES employee_profiles(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_index INTEGER,
    notes TEXT,
    reported_hours_spent INTEGER,
    last_modified TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employee_profiles TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employee_profiles TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;

INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Legal', 'Building A', 100000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('R&D', 'Building D', 800000.00);

INSERT INTO employee_profiles (first_name, last_name, email, department_id, base_salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 95000.00);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, base_salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 2, 85000.00);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, base_salary) VALUES ('Robert', 'Brown', 'robert.brown@company.com', 1, 105000.00);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, base_salary) VALUES ('Alice', 'White', 'alice.white@company.com', 3, 90000.00);

INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha System Upgrade', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Market Expansion', 'Planned', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Legal Review 2024', 'Completed', 3);

INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, complexity_index) VALUES (1, 'Database Migration', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, complexity_index) VALUES (1, 'UI Refactoring', 3, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, complexity_index) VALUES (2, 'Campaign Strategy', 4, 4);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employee_profiles(employee_id);
ALTER TABLE employee_profiles ADD COLUMN internal_extension VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employee_profiles(employee_id);
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER REFERENCES employee_profiles(employee_id);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN compliance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_employee_id INTEGER REFERENCES employee_profiles(employee_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_budget NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN payroll_bank_account VARCHAR(30);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN critical_path_flag BOOLEAN DEFAULT FALSE;