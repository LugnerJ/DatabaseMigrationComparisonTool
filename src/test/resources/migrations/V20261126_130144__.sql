DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY REFERENCES employees(id),
    role_title VARCHAR(100),
    clearance_level INTEGER DEFAULT 1,
    office_location VARCHAR(200)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 0,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_staff TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON project_tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS difficulty_rating INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS primary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS role_in_project VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS headquarters_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE departments ALTER COLUMN code SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN author_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS regional_office_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS work_shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS seniority_years INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS participation_type VARCHAR(50);
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN description SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS version_tag VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS certification_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assigned_by_user_id INTEGER;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN owner_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legal_compliance_check BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS encrypted_flag BOOLEAN;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_role_level INTEGER;