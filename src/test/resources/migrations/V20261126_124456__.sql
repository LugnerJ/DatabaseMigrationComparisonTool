DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Johnson', 'bob.johnson@example.com', '2019-06-10', 70000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'Williams', 'alice.williams@example.com', '2022-08-01', 75000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Charlie', 'Brown', 'charlie.brown@example.com', '2023-01-05', 88000.00);

INSERT INTO projects (department_id, title, description, start_date, end_date, status) VALUES (1, 'Cloud Migration', 'Moving internal servers to AWS', '2024-01-01', '2024-12-31', 'in-progress');
INSERT INTO projects (department_id, title, description, start_date, end_date, status) VALUES (2, 'Brand Campaign', 'Revamping company logo and colors', '2024-02-01', '2024-06-01', 'planned');
INSERT INTO projects (department_id, title, description, start_date, end_date, status) VALUES (3, 'Global Expansion', 'Entering new market in Europe', '2024-03-01', '2025-03-01', 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Sales Manager');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date, notes) VALUES (1, 1, 'Analyze legacy systems', 1, '2024-02-01 17:00:00', 'Check database dependencies');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date, notes) VALUES (1, 2, 'Configure VPCs', 2, '2024-02-15 17:00:00', 'Public and private subnets');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date, notes) VALUES (2, 3, 'Define target audience', 1, '2024-02-20 17:00:00', 'Primary focus: ages 25-40');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date, notes) VALUES (3, 4, 'Conduct market research', 2, '2024-03-10 17:00:00', 'Focus on German market');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date, notes) VALUES (1, 5, 'Write migration scripts', 1, '2024-03-01 17:00:00', 'Use Python for extraction');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN is_high_visibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (name, location, budget, region, building_code) VALUES ('Human Resources', 'Building A', 150000.00, 'North', 'B-A');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, is_active, phone_number, employment_type) VALUES (4, 'Sarah', 'Connor', 'sarah.c@example.com', '2023-05-10', 65000.00, TRUE, '555-0101', 'Full-time');
INSERT INTO projects (department_id, title, description, start_date, end_date, status, priority_level, risk_level) VALUES (4, 'Recruitment Drive', 'Hiring new talent', '2024-04-01', '2024-09-01', 'planned', 3, 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (1, 1, 'Test Migration', 1, 'Perform dry run on staging', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (2, 3, 'Design Logo', 2, 'Collaborate with agency', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (3, 4, 'Legal Compliance Check', 1, 'Ensure GDPR compliance', 9);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (4, 2, 'Interview Candidates', 2, 'Hold panel interviews', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (1, 5, 'Finalize Data Sync', 1, 'Verify data integrity', 7);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (2, 3, 'Setup Campaign Assets', 3, 'Host on cloud storage', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (3, 4, 'Setup Local Office', 1, 'Lease negotiations', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (4, 5, 'Update HR Portal', 2, 'Add candidate tracking', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (1, 1, 'Cleanup Old Servers', 3, 'Remove stale data', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (2, 3, 'Social Media Blast', 1, 'Launch across all platforms', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (3, 4, 'Register Brand in EU', 1, 'Submit paperwork to EU office', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (4, 2, 'Onboard New Hires', 2, 'Create system access', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (1, 5, 'User Training', 2, 'Workshop session', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (2, 3, 'Feedback Collection', 2, 'Survey via email', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (3, 4, 'Establish Partnerships', 3, 'Contact local distributors', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (4, 1, 'Policy Updates', 1, 'Revise handbooks', 7);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, notes, complexity_score) VALUES (1, 2, 'Post-migration Monitoring', 1, 'Monitor error rates', 4);