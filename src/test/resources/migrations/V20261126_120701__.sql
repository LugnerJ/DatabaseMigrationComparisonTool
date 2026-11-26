DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    headquarters TEXT,
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    phone_number TEXT,
    address TEXT,
    city TEXT,
    country TEXT,
    postal_code TEXT,
    ssn TEXT,
    emergency_contact TEXT,
    manager_id INTEGER REFERENCES employees(id),
    status TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    client_name TEXT,
    project_manager_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    status TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_lead;
GRANT SELECT, INSERT ON task_comments TO project_lead;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
INSERT INTO departments (name, code, budget, headquarters, established_date) VALUES ('Engineering', 'ENG', 500000.00, 'New York', '2020-01-01');
INSERT INTO departments (name, code, budget, headquarters, established_date) VALUES ('Human Resources', 'HR', 100000.00, 'San Francisco', '2019-05-15');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2021-02-01', 95000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2019-06-01', 85000, 'HR Manager');
INSERT INTO projects (name, description, start_date, budget, priority, client_name) VALUES ('Alpha', 'Legacy Migration', '2023-01-01', 200000.00, 1, 'Acme Corp');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status, estimated_hours) VALUES (1, 1, 'Refactor Auth', 'Fix authentication logic', '2023-12-31', 'In Progress', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial thoughts on refactoring');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage, start_date) VALUES (1, 1, 'Lead Developer', 100, '2023-01-01');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_code TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN currency TEXT DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN external_id UUID;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE employees ADD COLUMN slack_id TEXT;
ALTER TABLE employees ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN github_repo_url TEXT;
ALTER TABLE projects ADD COLUMN jira_board_id TEXT;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN building_id TEXT;
ALTER TABLE departments ADD COLUMN network_subnet TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_mask INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN license_plate TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN key_results TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE departments ADD COLUMN legal_entity TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN hobby TEXT;
ALTER TABLE employees ADD COLUMN alma_mater TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN status_code TEXT;
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);