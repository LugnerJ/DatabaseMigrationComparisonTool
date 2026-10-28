CREATE ROLE hr_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id INT NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hired_at DATE NOT NULL,
    salary NUMERIC(10,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(12,2) NOT NULL,
    created_by INT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    FOREIGN KEY (created_by) REFERENCES employees(id) ON DELETE CASCADE
);
CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    role VARCHAR(50) NOT NULL,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);
CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    due_date DATE,
    assignee INT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (assignee) REFERENCES employees(id) ON DELETE CASCADE
);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(id) ON DELETE CASCADE;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analytics_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_user;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_user;
GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON projects, employee_projects, tasks TO analytics_user;
GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, tasks TO app_admin;
GRANT project_manager TO app_admin;
GRANT hr_user TO app_admin;
GRANT analytics_user TO app_admin;