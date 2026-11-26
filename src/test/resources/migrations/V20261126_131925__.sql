DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code CHAR(10) UNIQUE NOT NULL,
    location TEXT DEFAULT 'Headquarters',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    status TEXT DEFAULT 'pending',
    due_date DATE
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG001'), ('Marketing', 'MKT001'), ('Finance', 'FIN001'), ('Human Resources', 'HR001'), ('Operations', 'OPS001');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000), ('Bob', 'Jones', 'bob@company.com', 1, 85000), ('Charlie', 'Brown', 'charlie@company.com', 2, 70000), ('David', 'Wilson', 'david@company.com', 3, 75000), ('Eve', 'Davis', 'eve@company.com', 4, 65000);
INSERT INTO projects (title, description, budget, department_id) VALUES ('Alpha', 'Core System Upgrade', 500000, 1), ('Beta', 'Campaign Launch', 150000, 2), ('Gamma', 'Budget Audit', 50000, 3), ('Delta', 'Employee Portal', 80000, 4), ('Epsilon', 'Warehouse Automation', 200000, 5);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead'), (1, 2, 'Developer'), (2, 3, 'Manager'), (3, 4, 'Analyst'), (4, 5, 'Coordinator');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Requirement Analysis', 1, 'completed'), (1, 'Database Design', 1, 'in-progress'), (2, 'Ad Design', 2, 'pending'), (3, 'Review Expenses', 3, 'pending'), (4, 'Portal Setup', 2, 'in-progress');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER DEFAULT 1000000;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Member';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_proj_title ON projects(title);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);
ALTER TABLE employees ADD COLUMN entry_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN experience_years INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN specialty TEXT;
ALTER TABLE departments ADD COLUMN head_of_department TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ALTER COLUMN budget TYPE NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(8, 2);
ALTER TABLE project_tasks ALTER COLUMN actual_hours TYPE NUMERIC(8, 2);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE employees ADD COLUMN social_security_id TEXT;
ALTER TABLE project_members ADD COLUMN participation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE departments ADD COLUMN building_number TEXT;
ALTER TABLE projects ADD COLUMN project_phase TEXT;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_group TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE departments ADD COLUMN secretary_email TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN assigned_to_id INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN pension_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE departments ADD COLUMN access_code TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_code TEXT;
ALTER TABLE employees ADD COLUMN uniform_size TEXT;
ALTER TABLE project_tasks ADD COLUMN urgency_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;