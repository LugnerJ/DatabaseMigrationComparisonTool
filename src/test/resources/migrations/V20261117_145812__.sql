DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_start DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    due_date DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (department_name, location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (department_name, location, budget_code) VALUES ('Marketing', 'Building B', 102);
INSERT INTO departments (department_name, location, budget_code) VALUES ('Human Resources', 'Building C', 103);
INSERT INTO departments (department_name, location, budget_code) VALUES ('Finance', 'Building D', 104);
INSERT INTO departments (department_name, location, budget_code) VALUES ('Sales', 'Building E', 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'a.brown@company.com', 2, 70000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'White', 'b.white@company.com', 3, 65000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Green', 'c.green@company.com', 4, 110000, 'Finance Manager');

INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Alpha System Upgrade', '2023-01-01', 1, 'PROJ-001');
INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Q1 Marketing Campaign', '2023-02-01', 2, 'PROJ-002');
INSERT INTO projects (project_name, start_date, department_id, project_code) VALUES ('Internal Audit', '2023-03-01', 4, 'PROJ-003');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, status) VALUES (1, 'Refactor Database', 1, 40, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, status) VALUES (1, 'Update Documentation', 2, 20, 'pending');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, status) VALUES (2, 'Email Blast Design', 3, 15, 'completed');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, status) VALUES (3, 'Review Balance Sheet', 5, 50, 'in-progress');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN skills TEXT[];
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10) DEFAULT 'EN';
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN goal_statement TEXT;
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN wing_code CHAR(1);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN role_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_start_date DATE;
ALTER TABLE projects ADD COLUMN phase_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_labels TEXT[];
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_id VARCHAR(30);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;