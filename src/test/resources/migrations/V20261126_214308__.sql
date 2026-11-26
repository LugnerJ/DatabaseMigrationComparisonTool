DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS job_titles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE job_titles (
    title_id SERIAL PRIMARY KEY,
    title_name VARCHAR(100) NOT NULL,
    base_salary INTEGER NOT NULL,
    min_years_exp INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit INTEGER NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    title_id INTEGER REFERENCES job_titles(title_id),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    contact_number VARCHAR(20),
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    total_budget INTEGER NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_status VARCHAR(20) DEFAULT 'PENDING'
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT ON job_titles TO application_user;
GRANT SELECT ON departments TO application_user;

GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON job_titles TO report_viewer;
GRANT SELECT ON departments TO report_viewer;

INSERT INTO job_titles (title_name, base_salary, min_years_exp) VALUES ('Software Engineer', 95000, 2);
INSERT INTO job_titles (title_name, base_salary, min_years_exp) VALUES ('Project Manager', 110000, 5);
INSERT INTO job_titles (title_name, base_salary, min_years_exp) VALUES ('Data Analyst', 85000, 1);
INSERT INTO job_titles (title_name, base_salary, min_years_exp) VALUES ('DevOps Engineer', 105000, 3);
INSERT INTO job_titles (title_name, base_salary, min_years_exp) VALUES ('Product Owner', 115000, 4);

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'NYC-01', 5000000);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Operations', 'SF-02', 3000000);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Product', 'LDN-03', 4000000);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, title_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2022-01-15', 1, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, title_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-06-20', 1, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, title_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2023-03-10', 2, 4);

INSERT INTO projects (project_name, start_date, total_budget, dept_id) VALUES ('Cloud Migration', '2024-01-01', 1000000, 1);
INSERT INTO projects (project_name, start_date, total_budget, dept_id) VALUES ('New App Launch', '2024-02-15', 750000, 3);

INSERT INTO project_members (proj_id, emp_id, role_assigned) VALUES (1, 1, 'Backend Dev');
INSERT INTO project_members (proj_id, emp_id, role_assigned) VALUES (1, 2, 'Lead Manager');
INSERT INTO project_members (proj_id, emp_id, role_assigned) VALUES (2, 3, 'DevOps Lead');

INSERT INTO project_tasks (proj_id, task_description, priority_level, assigned_to, due_date) VALUES (1, 'Refactor Database Schema', 2, 1, '2024-05-01');
INSERT INTO project_tasks (proj_id, task_description, priority_level, assigned_to, due_date) VALUES (1, 'Optimize API Endpoints', 1, 1, '2024-06-01');
INSERT INTO project_tasks (proj_id, task_description, priority_level, assigned_to, due_date) VALUES (2, 'Setup CI/CD Pipeline', 3, 3, '2024-04-15');

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE job_titles ADD COLUMN is_management BOOLEAN DEFAULT FALSE;
ALTER TABLE job_titles ADD COLUMN bonus_percentage NUMERIC(5,2);