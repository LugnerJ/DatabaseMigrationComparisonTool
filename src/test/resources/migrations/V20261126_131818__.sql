DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status TEXT DEFAULT 'todo'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, employees, projects, tasks, project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) 
VALUES (1, 'John', 'Doe', 'john.doe@example.com', 95000.00, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 88000.00, 'Backend Developer');

INSERT INTO projects (department_id, name, description, start_date, status) 
VALUES (1, 'Alpha', 'Cloud Migration', '2023-01-01', 'in-progress');

INSERT INTO tasks (project_id, assigned_to, title, description, estimated_hours) 
VALUES (1, 1, 'Setup DB', 'Initialize PostgreSQL clusters', 20);

INSERT INTO task_comments (task_id, author_id, content) 
VALUES (1, 2, 'Starting the database setup process now.');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity TEXT DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE task_comments ADD COLUMN visibility TEXT DEFAULT 'private';
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN country TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN version_number TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN contact_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE projects ADD COLUMN team_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN ip_address TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN roadmap_link TEXT;
ALTER TABLE tasks ADD COLUMN blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone_number TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER DEFAULT 14;
ALTER TABLE tasks ADD COLUMN icebox BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN original_message_id TEXT;
ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP WITH TIME ZONE;