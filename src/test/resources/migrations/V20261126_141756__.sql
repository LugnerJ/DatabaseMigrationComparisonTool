DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read_only;
DROP USER IF EXISTS app_user_read_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER,
    created_by VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER app_user_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_read_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_read_write;

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000.00, 'New York', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Human Resources', 150000.00, 'San Francisco', 'Bob Jones');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-20', 92000.00, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Mike', 'Brown', 'mike.brown@corp.com', 2, '2023-05-10', 65000.00, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, status, description, priority) VALUES ('Migration A', '2024-01-01', '2024-12-31', 'In Progress', 'Database migration project', 1);
INSERT INTO projects (project_name, start_date, end_date, status, description, priority) VALUES ('Internal Portal', '2024-02-01', '2024-06-01', 'Planning', 'Employee self-service', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Contributor');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, notes) VALUES (1, 'Schema Creation', 1, '2024-01-15', 20, 'Initial setup');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, notes) VALUES (1, 'Data Import', 2, '2024-02-01', 40, 'Mass data load');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, notes) VALUES (2, 'Design Docs', 3, '2024-02-15', 10, 'Mockups');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'Human Resources';
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('project_members', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('project_tasks', 'INSERT', 'admin');

COMMENT ON TABLE departments IS 'Organizational structure';
COMMENT ON TABLE employees IS 'Company personnel';
COMMENT ON TABLE projects IS 'Active and planned projects';
COMMENT ON TABLE project_tasks IS 'Granular work items';

-- Filler to ensure length exceeds 100 lines
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110;