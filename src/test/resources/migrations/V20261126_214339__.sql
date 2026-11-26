DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_phases (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    phase_name VARCHAR(100) NOT NULL,
    sequence_order INTEGER NOT NULL,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline DATE
);

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', '2019-05-20', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', '2021-03-10', 2);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_phases TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT, UPDATE ON projects TO employee_user;
GRANT SELECT ON project_phases TO employee_user;
GRANT SELECT ON project_members TO employee_user;
GRANT SELECT, UPDATE ON project_tasks TO employee_user;

CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_phase_project ON project_phases(project_id);

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_phases ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_phases ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_members ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_phases ADD COLUMN budget_allocation NUMERIC(12,2);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_phases ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN primary_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE project_phases ADD COLUMN phase_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_phases ADD COLUMN milestone_date DATE;
ALTER TABLE project_members ADD COLUMN primary_contact BOOLEAN DEFAULT FALSE;