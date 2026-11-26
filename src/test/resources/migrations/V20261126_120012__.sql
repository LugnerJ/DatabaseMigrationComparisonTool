DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER NOT NULL
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100) NOT NULL
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200) NOT NULL,
    due_date DATE NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 10), ('Developer', 5), ('Analyst', 3);
INSERT INTO departments (dept_name, location_city) VALUES ('Engineering', 'Berlin'), ('Finance', 'London'), ('HR', 'Paris');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000, 1, 1);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Migration', '2023-01-01', 500000);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Infra Setup', '2023-03-01');
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to) VALUES (1, 'Setup Database', 1, 1);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE roles ADD COLUMN department_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
INSERT INTO roles (role_name, access_level, description) VALUES ('Intern', 1, 'Entry level position');
INSERT INTO departments (dept_name, location_city, budget_center) VALUES ('Sales', 'Berlin', 'BC-SALES-001');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, role_id, active) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2022-05-20', 60000, 3, 3, TRUE);
INSERT INTO projects (project_name, start_date, budget, priority_rank) VALUES ('Data Pipeline', '2023-06-01', 250000, 2);
INSERT INTO project_milestones (project_id, milestone_name, due_date, progress_percentage) VALUES (2, 'Design Phase', '2023-07-01', 100);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to, estimated_hours) VALUES (2, 'Model Design', 2, 1, 40);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, hours_allocated, start_date) VALUES (2, 1, 'Lead', 80, '2023-06-01');
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN office_block CHAR(1);
ALTER TABLE roles ADD COLUMN seniority_years INTEGER;
ALTER TABLE roles ADD COLUMN bonus_multiplier NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_milestones ADD COLUMN critical_path BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
INSERT INTO roles (role_name, access_level, description, seniority_years) VALUES ('Principal Engineer', 15, 'High level expert', 10);
INSERT INTO departments (dept_name, location_city, budget_center, contact_email) VALUES ('Marketing', 'New York', 'BC-MKT-001', 'mkt@company.com');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, role_id, active, office_floor) VALUES ('Alice', 'Brown', 'alice.brown@company.com', '2021-11-10', 90000, 1, 4, TRUE, 2);
INSERT INTO projects (project_name, start_date, budget, priority_rank, risk_score) VALUES ('Legacy Sunset', '2024-01-01', 1000000, 1, 8);
INSERT INTO project_milestones (project_id, milestone_name, due_date, progress_percentage, critical_path) VALUES (3, 'Assessment', '2024-02-01', 50, TRUE);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to, estimated_hours, review_required) VALUES (3, 'Code Audit', 1, 1, 120, TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, hours_allocated, start_date, performance_rating) VALUES (3, 1, 'Lead', 200, '2024-01-01', 5);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN iso_certified BOOLEAN;
ALTER TABLE roles ADD COLUMN training_required BOOLEAN;
ALTER TABLE roles ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN gateway_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
INSERT INTO roles (role_name, access_level, description, seniority_years, training_required) VALUES ('QA Specialist', 4, 'Quality assurance', 2, TRUE);
INSERT INTO departments (dept_name, location_city, budget_center, contact_email, iso_certified) VALUES ('Legal', 'Geneva', 'BC-LEG-001', 'legal@company.com', TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, role_id, active, office_floor, tax_id) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', '2023-08-01', 55000, 4, 5, TRUE, 1, 'TX998877');
INSERT INTO projects (project_name, start_date, budget, priority_rank, risk_score, cost_center_id) VALUES ('GDPR Audit', '2024-03-01', 50000, 3, 2, 'CC-LEG-001');
INSERT INTO project_milestones (project_id, milestone_name, due_date, progress_percentage, critical_path, vendor_name) VALUES (4, 'Compliance Check', '2024-04-01', 10, TRUE, 'External Audit Co');
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to, estimated_hours, verification_code) VALUES (4, 'Review Data', 3, 2, 20, 'V-001');
INSERT INTO project_assignments (project_id, emp_id, role_assigned, hours_allocated, start_date, contract_type) VALUES (4, 2, 'Auditor', 40, '2024-03-01', 'Contractor')