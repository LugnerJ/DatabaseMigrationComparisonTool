DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(150),
    employment_status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_details(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR-01', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL-01', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT-01', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND-01', 300000.00);

INSERT INTO employee_details (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'asmith@corp.com', 95000, 'Senior Developer');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bjones@corp.com', 85000, 'DevOps Engineer');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Davis', 'cdavis@corp.com', 70000, 'HR Coordinator');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'dprince@corp.com', 90000, 'Account Manager');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'enorton@corp.com', 75000, 'Content Strategist');

INSERT INTO projects (department_id, project_name, status, priority_level) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (department_id, project_name, status, priority_level) VALUES (1, 'API Refactoring', 'PENDING', 2);
INSERT INTO projects (department_id, project_name, status, priority_level) VALUES (3, 'Global Sales Campaign', 'ACTIVE', 1);
INSERT INTO projects (department_id, project_name, status, priority_level) VALUES (4, 'Social Media Expansion', 'ACTIVE', 2);
INSERT INTO projects (department_id, project_name, status, priority_level) VALUES (5, 'Innovation Lab', 'PLANNING', 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Infrastructure Provisioning', 2, 25);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Lead Generation Analysis', 4, 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Content Calendar Update', 5, 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (5, 'Whitepaper Drafting', 1, 50);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN state VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employee_details(id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN infrastructure_cost_center VARCHAR(100);
ALTER TABLE projects ADD COLUMN software_stack_tags TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN closure_notes TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN location_region VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employee_details(id);
ALTER TABLE departments ADD COLUMN business_unit_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN access_level_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);