DROP TABLE IF EXISTS billing_entries;
DROP TABLE IF EXISTS task_allocations;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP ROLE IF EXISTS payroll_user;
CREATE ROLE payroll_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
DROP ROLE IF EXISTS analytics_user;
CREATE ROLE analytics_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL UNIQUE,
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(14,2),
    status TEXT DEFAULT 'planning'
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    role TEXT NOT NULL,
    department TEXT NOT NULL
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    milestone_name TEXT NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_allocations (
    allocation_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    allocation_hours NUMERIC(6,2) NOT NULL,
    assigned_at TIMESTAMPTZ DEFAULT NOW()
);
CREATE TABLE billing_entries (
    billing_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    amount NUMERIC(12,2) NOT NULL,
    billing_date DATE DEFAULT CURRENT_DATE,
    description TEXT
);
GRANT SELECT, INSERT, UPDATE ON TABLE billing_entries, task_allocations TO payroll_user;
GRANT SELECT ON TABLE projects, project_milestones, billing_entries TO analytics_user