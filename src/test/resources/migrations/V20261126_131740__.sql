DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_role;
DROP ROLE IF EXISTS db_user_admin;
DROP ROLE IF EXISTS db_user_viewer;
CREATE ROLE manager_role;
CREATE ROLE intern_role;
CREATE USER db_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO db_user_admin;
GRANT intern_role TO db_user_viewer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO db_user_viewer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO db_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO db_user_admin;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Tokyo', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Paris', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (3, 'David', 'Miller', 'david@company.com', 80000);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Cloud Migration', 'Migrate infrastructure to AWS', 'In Progress', 1);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Mobile App', 'Develop iOS app', 'Planned', 2);
INSERT INTO projects (title, description, status, priority_level) VALUES ('Database Upgrade', 'Upgrade to PostgreSQL 16', 'In Progress', 1);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Setup VPC', 20, 1);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Configure EC2', 40, 2);
INSERT INTO tasks (project_id, title, estimated_hours, assigned_to) VALUES (3, 'Run Pre-migration script', 10, 1);
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (3, 1, 'Lead Architect');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_suffix INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE departments ADD COLUMN work_hours_start TIME;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN yearly_goal TEXT;
ALTER TABLE employees ADD COLUMN commute_distance_km NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cleaning_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legal_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN pet_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN ticket_system_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN climate_control_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE projects ADD COLUMN profitability_index NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_training_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_office_setup_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN execution_order_priority INTEGER;