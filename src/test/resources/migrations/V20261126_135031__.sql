DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'OPEN',
    complexity_points INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    PRIMARY KEY (employee_id, project_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, UPDATE ON project_tasks TO lead_developer;
GRANT SELECT, INSERT ON task_comments TO lead_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE projects ADD COLUMN kpi_goal_string VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN estimated_hours_required NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours_logged NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_code UUID DEFAULT gen_random_uuid();
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN internal_log_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_location_address TEXT;
ALTER TABLE departments ADD COLUMN is_headquarters BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date_on_project DATE;
ALTER TABLE project_assignments ADD COLUMN end_date_on_project DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_skill_used VARCHAR(100);
INSERT INTO departments (name, code, budget, contact_email) VALUES ('Research', 'RND', 500000.00, 'rnd@corp.com');
INSERT INTO departments (name, code, budget, contact_email) VALUES ('Engineering', 'ENG', 750000.00, 'eng@corp.com');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Smith', 'alice@corp.com', 1, 95000, 'ACTIVE');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Jones', 'bob@corp.com', 2, 85000, 'ACTIVE');
INSERT INTO projects (title, description, owner_id, department_id) VALUES ('Project Alpha', 'Strategic initiative', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, complexity_points) VALUES (1, 'Initial Analysis', 2, 'IN_PROGRESS', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks promising');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Lead Developer');