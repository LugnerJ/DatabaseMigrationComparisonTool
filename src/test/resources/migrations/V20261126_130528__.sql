DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Tokyo', 300000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000);

INSERT INTO projects (project_name, start_date, priority, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, priority, status) VALUES ('Mobile App Redesign', '2023-06-01', 2, 'Planning');

INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Setup DB', 1, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'API Integration', 2, 40);

INSERT INTO task_comments (task_id, comment_body, commented_by) VALUES (1, 'Database schema finalized', 1);
INSERT INTO task_comments (task_id, comment_body, commented_by) VALUES (2, 'Waiting on credentials', 2);

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Dev', 120);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Backend Engineer', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN est_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN lead_project_manager INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN campus_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN urgent_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_pct NUMERIC(5,2);