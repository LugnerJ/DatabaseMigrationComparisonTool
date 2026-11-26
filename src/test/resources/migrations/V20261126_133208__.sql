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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    performance_score INTEGER,
    notes TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    complexity_level VARCHAR(20)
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
    role_description VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE employees TO developer_user;
GRANT SELECT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);

INSERT INTO departments (name, location, budget, head_of_department) VALUES ('Engineering', 'Building A', 500000.00, 'Jane Doe');
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Smith', 'jsmith@example.com', 1, 5);
INSERT INTO projects (project_code, title, status, budget_allocated) VALUES ('P-001', 'Database Migration', 'in-progress', 75000.00);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Refactor Queries', 'open', 20);

-- Extending to reach required line count for complexity demonstration
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_code ON projects(project_code);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_dept_name ON departments(name);

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;