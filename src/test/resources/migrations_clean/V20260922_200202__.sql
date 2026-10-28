DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL UNIQUE,
    description TEXT,
    budget_allocated NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget_allocated >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL UNIQUE,
    skill_category VARCHAR(80) NOT NULL DEFAULT 'General'
);

CREATE TABLE employee_skills (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    skill_id INTEGER NOT NULL REFERENCES skills(skill_id) ON DELETE RESTRICT,
    proficiency_level SMALLINT NOT NULL DEFAULT 1 CHECK (proficiency_level BETWEEN 1 AND 5),
    certified_on DATE,
    PRIMARY KEY (employee_id, skill_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','ACTIVE','ON_HOLD','COMPLETED','CANCELLED')),
    total_budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    joined_at DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
    task_title VARCHAR(250) NOT NULL,
    task_description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM' CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    due_date DATE,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    task_id INTEGER NOT NULL REFERENCES tasks(task_id) ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    hours_logged NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_logged >= 0),
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

DROP ROLE IF EXISTS hr_administrator;
CREATE ROLE hr_administrator LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS project_manager_role;
CREATE ROLE project_manager_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_analyst;
CREATE ROLE readonly_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS application_service_account;
CREATE ROLE application_service_account LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO hr_administrator, project_manager_role, readonly_analyst, application_service_account;

GRANT USAGE ON SCHEMA public TO hr_administrator, project_manager_role, readonly_analyst, application_service_account;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_administrator;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_administrator;
GRANT SELECT, INSERT, UPDATE, DELETE ON skills TO hr_administrator;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO hr_administrator;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_role;
GRANT SELECT ON departments TO project_manager_role;
GRANT SELECT ON employees TO project_manager_role;

GRANT SELECT ON departments TO readonly_analyst;
GRANT SELECT ON employees TO readonly_analyst;
GRANT SELECT ON skills TO readonly_analyst;
GRANT SELECT ON employee_skills TO readonly_analyst;
GRANT SELECT ON projects TO readonly_analyst;
GRANT SELECT ON project_members TO readonly_analyst;
GRANT SELECT ON tasks TO readonly_analyst;
GRANT SELECT ON task_assignments TO readonly_analyst;
GRANT SELECT ON audit_log TO readonly_analyst;

GRANT SELECT, INSERT, UPDATE ON departments TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON employees TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON skills TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON projects TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_service_account;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO application_service_account;
GRANT SELECT, INSERT ON audit_log TO application_service_account;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_administrator;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service_account;

REVOKE DELETE ON audit_log FROM application_service_account;
REVOKE ALL ON departments, employees, skills, employee_skills, projects, project_members, tasks, task_assignments, audit_log FROM PUBLIC;