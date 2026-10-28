DROP TABLE IF EXISTS department_employees CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_comments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP SCHEMA IF EXISTS company_management CASCADE;
CREATE SCHEMA company_management;
CREATE TABLE company_management.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(10) UNIQUE NOT NULL,
  budget NUMERIC(15,2) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_management.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12,2) NOT NULL,
  department_id INTEGER NOT NULL,
  manager_id INTEGER,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES company_management.departments(department_id),
  CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES company_management.employees(employee_id)
);
CREATE TABLE company_management.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15,2) NOT NULL,
  department_id INTEGER NOT NULL,
  status VARCHAR(50) NOT NULL CHECK (status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES company_management.departments(department_id)
);
CREATE TABLE company_management.tasks (
  task_id SERIAL PRIMARY KEY,
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  project_id INTEGER NOT NULL,
  assigned_to INTEGER,
  priority VARCHAR(20) NOT NULL CHECK (priority IN ('low', 'medium', 'high', 'critical')),
  status VARCHAR(50) NOT NULL CHECK (status IN ('todo', 'in_progress', 'review', 'completed', 'blocked')),
  due_date DATE,
  estimated_hours NUMERIC(8,2),
  actual_hours NUMERIC(8,2),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES company_management.projects(project_id),
  CONSTRAINT fk_tasks_assigned_to FOREIGN KEY (assigned_to) REFERENCES company_management.employees(employee_id)
);
CREATE TABLE company_management.task_comments (
  comment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL,
  employee_id INTEGER NOT NULL,
  comment_text TEXT NOT NULL,
  is_internal BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_comments_task FOREIGN KEY (task_id) REFERENCES company_management.tasks(task_id),
  CONSTRAINT fk_comments_employee FOREIGN KEY (employee_id) REFERENCES company_management.employees(employee_id)
);
CREATE TABLE company_management.employee_projects (
  employee_project_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL,
  project_id INTEGER NOT NULL,
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5,2) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_emp_proj_employee FOREIGN KEY (employee_id) REFERENCES company_management.employees(employee_id),
  CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES company_management.projects(project_id),
  CONSTRAINT unique_employee_project UNIQUE (employee_id, project_id)
);
CREATE INDEX idx_employees_department_id ON company_management.employees(department_id);
CREATE INDEX idx_employees_manager_id ON company_management.employees(manager_id);
CREATE INDEX idx_employees_email ON company_management.employees(email);
CREATE INDEX idx_projects_department_id ON company_management.projects(department_id);
CREATE INDEX idx_projects_status ON company_management.projects(status);
CREATE INDEX idx_tasks_project_id ON company_management.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON company_management.tasks(assigned_to);
CREATE INDEX idx_tasks_status ON company_management.tasks(status);
CREATE INDEX idx_tasks_priority ON company_management.tasks(priority);
CREATE INDEX idx_comments_task_id ON company_management.task_comments(task_id);
CREATE INDEX idx_comments_employee_id ON company_management.task_comments(employee_id);
CREATE INDEX idx_employee_projects_employee_id ON company_management.employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON company_management.employee_projects(project_id);
DROP USER IF EXISTS company_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;
DROP USER IF EXISTS analyst_user;
CREATE USER company_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON SCHEMA company_management TO company_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA company_management TO company_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA company_management TO company_admin;
GRANT USAGE ON SCHEMA company_management TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_management.projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_management.tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_management.employee_projects TO project_manager;
GRANT SELECT ON company_management.employees TO project_manager;
GRANT SELECT ON company_management.departments TO project_manager;
GRANT USAGE ON SCHEMA company_management TO team_member;
GRANT SELECT ON company_management.projects TO team_member;
GRANT SELECT, INSERT, UPDATE ON company_management.tasks TO team_member;
GRANT SELECT, INSERT ON company_management.task_comments TO team_member;
GRANT SELECT ON company_management.employees TO team_member;
GRANT SELECT ON company_management.departments TO team_member;
GRANT SELECT ON company_management.employee_projects TO team_member;
GRANT USAGE ON SCHEMA company_management TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA company_management TO analyst_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA company_management GRANT SELECT ON TABLES TO analyst_user;