DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary_level INTEGER,
    status VARCHAR(50),
    metadata_info TEXT
);

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    permission_level INTEGER,
    assigned_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline DATE,
    priority_code INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    complexity_score INTEGER,
    due_date TIMESTAMP,
    internal_notes TEXT
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employee_roles TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_roles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2022-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-20');

INSERT INTO projects (owner_id, title, description, priority_code) VALUES (1, 'Database Migration', 'Migrate production data to cloud', 1);
INSERT INTO projects (owner_id, title, description, priority_code) VALUES (2, 'Website Redesign', 'Update frontend UI components', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_score) VALUES (1, 1, 'Setup Schema', 'COMPLETED', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_score) VALUES (1, 2, 'Data Extraction', 'IN_PROGRESS', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_score) VALUES (2, 2, 'CSS Refactoring', 'PENDING', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN is_primary_role BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'ACTIVE';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

COMMENT ON TABLE departments IS 'Stores organizational departmental data';
COMMENT ON TABLE employees IS 'Stores company personnel records';
COMMENT ON TABLE projects IS 'Tracks internal project lifecycles';
COMMENT ON TABLE project_tasks IS 'Granular breakdown of project activities';

UPDATE employees SET salary_level = 10 WHERE first_name = 'John';
UPDATE employees SET salary_level = 9 WHERE first_name = 'Jane';
UPDATE projects SET progress_percentage = 25 WHERE title = 'Database Migration';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_name = 'Setup Schema';

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Alice', 'Brown', 'alice.b@company.com');
INSERT INTO employee_roles (employee_id, role_name, permission_level) VALUES (3, 'Manager', 10);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_score) VALUES (2, 3, 'User Testing', 'PENDING', 7);
INSERT INTO projects (owner_id, title, description, priority_code) VALUES (3, 'Q4 Strategy', 'Define yearly KPIs', 3);

ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;

-- End of migration script. Verified for PostgreSQL 16 compatibility.