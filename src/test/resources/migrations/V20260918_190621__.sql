DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    budget_allocation NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    job_title VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    budget NUMERIC(12, 2) NOT NULL,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    task_status VARCHAR(50) DEFAULT 'TODO',
    priority_level VARCHAR(20) DEFAULT 'MEDIUM',
    due_date DATE,
    completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    permission_description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL,
    action_performed VARCHAR(255) NOT NULL,
    table_affected VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    timestamp_of_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead ON projects(lead_employee_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to_employee_id);
CREATE INDEX idx_roles_employee ON role_assignments(employee_id);
CREATE INDEX idx_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_user ON audit_logs(user_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(timestamp_of_action);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

INSERT INTO departments (department_name, description, budget_allocation) VALUES
    ('Engineering', 'Software and hardware engineering department', 500000.00),
    ('Sales', 'Sales and business development department', 350000.00),
    ('Human Resources', 'HR and talent management department', 200000.00),
    ('Operations', 'Operations and logistics department', 450000.00),
    ('Marketing', 'Marketing and communications department', 300000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, job_title, is_active) VALUES
    ('John', 'Doe', 'john.doe@example.com', '555-0101', 1, '2020-01-15', 95000.00, 'Senior Engineer', TRUE),
    ('Jane', 'Smith', 'jane.smith@example.com', '555-0102', 1, '2021-03-20', 85000.00, 'Software Engineer', TRUE),
    ('Robert', 'Johnson', 'robert.johnson@example.com', '555-0103', 2, '2019-06-10', 75000.00, 'Sales Manager', TRUE),
    ('Emily', 'Williams', 'emily.williams@example.com', '555-0104', 3, '2020-09-05', 70000.00, 'HR Specialist', TRUE),
    ('Michael', 'Brown', 'michael.brown@example.com', '555-0105', 4, '2021-01-12', 80000.00, 'Operations Manager', TRUE);

INSERT INTO projects (project_name, project_description, department_id, start_date, end_date, project_status, budget, lead_employee_id) VALUES
    ('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', 1, '2024-01-01', '2024-12-31', 'IN_PROGRESS', 250000.00, 1),
    ('Mobile App Development', 'Develop new mobile application for customers', 1, '2024-02-01', '2024-08-31', 'IN_PROGRESS', 180000.00, 2),
    ('Sales Territory Expansion', 'Expand sales operations to new markets', 2, '2024-03-01', '2024-11-30', 'PLANNING', 150000.00, 3),
    ('Process Optimization Project', 'Streamline operational processes and workflows', 4, '2024-01-15', '2024-09-30', 'IN_PROGRESS', 120000.00, 5);

INSERT INTO project_tasks (project_id, task_name, task_description, assigned_to_employee_id, task_status, priority_level, due_date, completion_percentage) VALUES
    (1, 'Infrastructure Assessment', 'Evaluate current infrastructure and plan migration strategy', 1, 'IN_PROGRESS', 'HIGH', '2024-02-28', 60.00),
    (1, 'Database Migration', 'Migrate all databases to cloud environment', 2, 'TODO', 'HIGH', '2024-04-30', 0.00),
    (2, 'Prototype Development', 'Develop mobile app prototype and conduct user testing', 2, 'IN_PROGRESS', 'HIGH', '2024-03-31', 45.00),
    (3, 'Market Research Analysis', 'Conduct comprehensive market research for new territories', 3, 'TODO', 'MEDIUM', '2024-04-15', 0.00),
    (4, 'Process Documentation', 'Document current processes and identify improvement areas', 5, 'IN_PROGRESS', 'MEDIUM', '2024-03-30', 70.00);

INSERT INTO role_assignments (employee_id, role_name, is_active, description) VALUES
    (1, 'Project Lead', TRUE, 'Leads technical projects and mentors junior engineers'),
    (2, 'Developer', TRUE, 'Software development and code maintenance'),
    (3, 'Sales Manager', TRUE, 'Manages sales team and customer relationships'),
    (4, 'HR Administrator', TRUE, 'Manages HR processes and employee records'),
    (5, 'Operations Director', TRUE, 'Oversees operational efficiency and logistics');

INSERT INTO user_permissions (role_name, resource_type, action_type, is_active, permission_description) VALUES
    ('Project Lead', 'projects', 'CREATE', TRUE, 'Can create new projects'),
    ('Project Lead', 'projects', 'UPDATE', TRUE, 'Can update project information'),
    ('Project Lead', 'project_tasks', 'CREATE', TRUE, 'Can create new tasks'),
    ('Project Lead', 'project_tasks', 'UPDATE', TRUE, 'Can update task assignments'),
    ('Developer', 'project_tasks', 'UPDATE', TRUE, 'Can update task status'),
    ('Developer', 'audit_logs', 'SELECT', TRUE, 'Can view audit logs'),
    ('Sales Manager', 'employees', 'SELECT', TRUE, 'Can view employee information'),
    ('Sales Manager', 'projects', 'SELECT', TRUE, 'Can view project details'),
    ('HR Administrator', 'employees', 'CREATE', TRUE, 'Can add new employees'),
    ('HR Administrator', 'employees', 'UPDATE', TRUE, 'Can modify employee records');

INSERT INTO audit_logs (user_name, action_performed, table_affected, record_id, new_values) VALUES
    ('app_admin', 'Initial data setup', 'departments', 1, 'Created Engineering department'),
    ('app_admin', 'Initial data setup', 'employees', 1, 'Added John Doe to Engineering'),
    ('app_user', 'Project creation', 'projects', 1, 'Created Cloud Migration Initiative project'),
    ('app_user', 'Task assignment', 'project_tasks', 1, 'Assigned Infrastructure Assessment task');

REVOKE TRUNCATE ON audit_logs FROM app_user;
REVOKE DELETE ON audit_logs FROM app_user;

GRANT app_user TO app_admin;
GRANT app_readonly TO app_admin;