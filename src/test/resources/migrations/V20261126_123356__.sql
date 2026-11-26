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
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    estimated_cost NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority_level INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'Building A', 5000000.00, 'ENG');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Marketing', 'Building B', 1200000.00, 'MKT');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000.00, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Jane', 'Smith', 'jane.s@company.com', '2021-03-22', 92000.00, 'Lead Architect');
INSERT INTO projects (owner_id, project_name, description, status, priority) VALUES (2, 'Core Migration', 'Database structural overhaul', 'in_progress', 5);
INSERT INTO tasks (project_id, assigned_to, title, details, priority_level) VALUES (1, 1, 'Setup Schema', 'Define tables and users', 5);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Ensure all constraints are documented');
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 1, 'Full Stack Dev', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 2, 'Project Architect', TRUE);

COMMENT ON TABLE projects IS 'Stores comprehensive data regarding project timelines and ownership';
COMMENT ON COLUMN tasks.status IS 'Status options: todo, in_progress, blocked, completed';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments;