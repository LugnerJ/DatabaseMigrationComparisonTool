DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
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
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT SELECT ON projects, project_tasks TO analyst_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 2000000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 1500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building D', 800000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building E', 3000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 'Junior Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 2, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-07-19', 3, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2023-01-10', 4, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Alpha System', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Global Launch', '2024-02-01', '2024-06-01', 'Planned', 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Q1 Review', '2024-04-01', '2024-04-30', 'Completed', 3);

INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, deadline) VALUES (1, 'Setup DB', 'Initialize database schema', 1, 10, '2024-01-10 17:00:00+00');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, deadline) VALUES (1, 'API Design', 'Define REST endpoints', 2, 40, '2024-01-20 17:00:00+00');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, deadline) VALUES (2, 'Ad Campaign', 'Design social media ads', 1, 20, '2024-02-15 17:00:00+00');

INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (2, 2, 'Developer');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (3, 3, 'Campaign Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_ext INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10,2);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_user INTEGER;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN quality_rating INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_photo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(200);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level_granted INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN working_environment_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN approval_workflow_id INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN impact_factor NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN equipment_used_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_member_status BOOLEAN;
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN regulatory_compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN contingency_plan_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(10);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(20)