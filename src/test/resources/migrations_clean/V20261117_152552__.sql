DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_worker;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    meta_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    job_title VARCHAR(100),
    hiring_date DATE,
    work_phone VARCHAR(50),
    address VARCHAR(500),
    is_full_time BOOLEAN,
    skills TEXT[]
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    lead_developer_id INTEGER REFERENCES employees(id),
    is_urgent BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    joined_date DATE,
    assigned_hours INTEGER,
    is_lead BOOLEAN,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    feedback_notes TEXT,
    estimated_time_days INTEGER,
    created_by_user VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO alice_admin;
GRANT employee_role TO bob_worker;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
INSERT INTO departments (name, budget, location, established_date, head_of_department, is_active, meta_info, internal_code, contact_email) 
VALUES ('Engineering', 500000.00, 'Building A', '2020-01-01', 'John Doe', TRUE, 'Core team', 'ENG-01', 'eng@company.com');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, hiring_date, work_phone, address, is_full_time, skills, middle_name, emergency_contact, clearance_level)
VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 95000, 'Senior Developer', '2021-05-15', '555-0101', '123 Pine St', TRUE, ARRAY['Java', 'SQL', 'Python'], 'M', 'Emergency 1', 3);
INSERT INTO projects (name, description, start_date, end_date, priority, budget_allocated, department_id, status, lead_developer_id, is_urgent, project_code, client_name, contract_id, is_confidential)
VALUES ('Migration Project', 'Database migration to Postgres', '2023-01-01', '2023-12-31', 1, 100000, 1, 'In Progress', 1, TRUE, 'PROJ-001', 'Tech Corp', 'CNT-99', FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, is_completed, complexity_level, feedback_notes, estimated_time_days, created_by_user)
VALUES (1, 'Schema Design', 1, '2023-06-01', TRUE, 5, 'Looks good', 10, 'alice_admin');
INSERT INTO project_members (project_id, employee_id, role_in_project, joined_date, assigned_hours, is_lead)
VALUES (1, 1, 'Lead', '2023-01-01', 40, TRUE);
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Developer';
UPDATE projects SET status = 'Completed' WHERE project_code = 'PROJ-001' AND end_date < CURRENT_DATE;
DELETE FROM project_tasks WHERE complexity_level = 1 AND is_completed = TRUE;
ALTER TABLE departments ADD COLUMN operational_cost INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_account VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_members ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_level_in_project VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE project_members ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_visibility_level INTEGER;
ALTER TABLE departments ADD COLUMN is_revenue_generating BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN primary_location_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN time_zone_offset VARCHAR(10);