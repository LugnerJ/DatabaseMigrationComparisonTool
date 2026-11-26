DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE ROLE project_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_role;
CREATE ROLE developer_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT developer_role TO project_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Building D');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 90000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Junior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 80000, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'ed@company.com', 70000, 'Operations Analyst');
INSERT INTO projects (title, description, start_date, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'in-progress', 1);
INSERT INTO projects (title, description, start_date, status, priority) VALUES ('Brand Refresh', 'Update company logo and media', '2023-02-15', 'planned', 2);
INSERT INTO projects (title, description, start_date, status, priority) VALUES ('Employee Portal', 'Build internal HR tool', '2023-03-01', 'planned', 3);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Backup DB', 1, '2023-01-10 17:00:00', 8);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 2, '2023-01-12 17:00:00', 16);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Design Mockups', 3, '2023-02-20 17:00:00', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'Requirements Gathering', 4, '2023-03-05 17:00:00', 20);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Backups completed successfully', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Starting VPC setup', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Initial mockups submitted for review', 3);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Owner');
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (2, 2, 50);
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (3, 3, 100);
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (4, 4, 100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN severity_rating INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN signature_text TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN sabbatical_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER REFERENCES employees(employee_id)