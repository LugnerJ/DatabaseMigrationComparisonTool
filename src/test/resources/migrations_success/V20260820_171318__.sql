DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS time_tracking;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS task_categories;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (department_id SERIAL PRIMARY KEY, department_name VARCHAR(255) NOT NULL UNIQUE, department_description TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT TRUE);

CREATE TABLE employees (employee_id SERIAL PRIMARY KEY, first_name VARCHAR(100) NOT NULL, last_name VARCHAR(100) NOT NULL, email_address VARCHAR(255) NOT NULL UNIQUE, phone_number VARCHAR(20), employee_status VARCHAR(50) DEFAULT 'ACTIVE', department_id INTEGER NOT NULL REFERENCES departments(department_id), hire_date DATE NOT NULL, salary_amount NUMERIC(12,2), manager_id INTEGER REFERENCES employees(employee_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE roles (role_id SERIAL PRIMARY KEY, role_name VARCHAR(100) NOT NULL UNIQUE, role_description TEXT, permission_level INTEGER DEFAULT 0, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE user_permissions (permission_id SERIAL PRIMARY KEY, role_id INTEGER NOT NULL REFERENCES roles(role_id), employee_id INTEGER NOT NULL REFERENCES employees(employee_id), permission_type VARCHAR(100) NOT NULL, permission_status VARCHAR(50) DEFAULT 'GRANTED', granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, granted_by VARCHAR(255), expires_at TIMESTAMP, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, UNIQUE(role_id, employee_id, permission_type));

CREATE TABLE projects (project_id SERIAL PRIMARY KEY, project_name VARCHAR(255) NOT NULL, project_description TEXT, department_id INTEGER NOT NULL REFERENCES departments(department_id), project_status VARCHAR(50) DEFAULT 'PLANNING', budget_amount NUMERIC(15,2), start_date DATE NOT NULL, end_date DATE, project_manager_id INTEGER REFERENCES employees(employee_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE project_assignments (assignment_id SERIAL PRIMARY KEY, project_id INTEGER NOT NULL REFERENCES projects(project_id), employee_id INTEGER NOT NULL REFERENCES employees(employee_id), role_in_project VARCHAR(100) NOT NULL, assignment_status VARCHAR(50) DEFAULT 'ACTIVE', allocation_percentage NUMERIC(5,2) DEFAULT 100, start_date DATE NOT NULL, end_date DATE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, UNIQUE(project_id, employee_id));

CREATE TABLE task_categories (category_id SERIAL PRIMARY KEY, category_name VARCHAR(100) NOT NULL UNIQUE, category_description TEXT, category_color VARCHAR(7), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE tasks (task_id SERIAL PRIMARY KEY, project_id INTEGER NOT NULL REFERENCES projects(project_id), task_title VARCHAR(255) NOT NULL, task_description TEXT, category_id INTEGER REFERENCES task_categories(category_id), assigned_to_id INTEGER REFERENCES employees(employee_id), task_status VARCHAR(50) DEFAULT 'TODO', priority_level VARCHAR(50) DEFAULT 'MEDIUM', estimated_hours NUMERIC(10,2), actual_hours NUMERIC(10,2), due_date DATE, created_by_id INTEGER REFERENCES employees(employee_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE task_comments (comment_id SERIAL PRIMARY KEY, task_id INTEGER NOT NULL REFERENCES tasks(task_id), commented_by_id INTEGER NOT NULL REFERENCES employees(employee_id), comment_text TEXT NOT NULL, is_edited BOOLEAN DEFAULT FALSE, edited_at TIMESTAMP, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE time_tracking (time_entry_id SERIAL PRIMARY KEY, task_id INTEGER NOT NULL REFERENCES tasks(task_id), employee_id INTEGER NOT NULL REFERENCES employees(employee_id), hours_worked NUMERIC(10,2) NOT NULL, work_date DATE NOT NULL, work_description TEXT, entry_status VARCHAR(50) DEFAULT 'PENDING', approved_by_id INTEGER REFERENCES employees(employee_id), approved_at TIMESTAMP, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, UNIQUE(task_id, employee_id, work_date));

CREATE TABLE audit_logs (audit_id BIGSERIAL PRIMARY KEY, table_name VARCHAR(100) NOT NULL, operation_type VARCHAR(20) NOT NULL, record_id INTEGER, old_values TEXT, new_values TEXT, changed_by VARCHAR(255), change_reason TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, ip_address VARCHAR(45));

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_user_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_manager_id ON projects(project_manager_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to_id ON tasks(assigned_to_id);
CREATE INDEX idx_tasks_category_id ON tasks(category_id);
CREATE INDEX idx_tasks_created_by_id ON tasks(created_by_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_commented_by_id ON task_comments(commented_by_id);
CREATE INDEX idx_time_tracking_task_id ON time_tracking(task_id);
CREATE INDEX idx_time_tracking_employee_id ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_work_date ON time_tracking(work_date);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO departments (department_name, department_description, is_active) VALUES ('Engineering', 'Software Engineering and Development Department with focus on infrastructure and scalability', TRUE);
INSERT INTO departments (department_name, department_description, is_active) VALUES ('Sales', 'Sales and Business Development Department responsible for client acquisition', TRUE);
INSERT INTO departments (department_name, department_description, is_active) VALUES ('Human Resources', 'Human Resources and Recruitment Department managing organizational talent', TRUE);
INSERT INTO departments (department_name, department_description, is_active) VALUES ('Finance', 'Financial Planning and Analysis Department overseeing budget and resources', TRUE);
INSERT INTO departments (department_name, department_description, is_active) VALUES ('Marketing', 'Marketing and Communications Department for brand and market strategy', TRUE);

INSERT INTO roles (role_name, role_description, permission_level) VALUES ('SUPER_ADMIN', 'Super Administrator with full system access and authority', 100);
INSERT INTO roles (role_name, role_description, permission_level) VALUES ('ADMIN', 'Administrator with high-level system access and management capabilities', 80);
INSERT INTO roles (role_name, role_description, permission_level) VALUES ('PROJECT_MANAGER', 'Project Manager with project oversight capabilities and team coordination', 60);
INSERT INTO roles (role_name, role_description, permission_level) VALUES ('TEAM_LEAD', 'Team Lead with team management responsibilities and decision authority', 50);
INSERT INTO roles (role_name, role_description, permission_level) VALUES ('DEVELOPER', 'Developer with standard development access and technical capabilities', 30);
INSERT INTO roles (role_name, role_description, permission_level) VALUES ('VIEWER', 'Viewer with read-only access to system information', 10);

INSERT INTO task_categories (category_name, category_description, category_color) VALUES ('Bug Fix', 'Issues and bug fixes requiring immediate attention and resolution', '#FF0000');
INSERT INTO task_categories (category_name, category_description, category_color) VALUES ('Feature Development', 'New feature implementation and enhancement of existing functionality', '#00FF00');
INSERT INTO task_categories (category_name, category_description, category_color) VALUES ('Documentation', 'Documentation and specifications for comprehensive system understanding', '#0000FF');
INSERT INTO task_categories (category_name, category_description, category_color) VALUES ('Refactoring', 'Code refactoring and improvements for better maintainability', '#FFFF00');
INSERT INTO task_categories (category_name, category_description, category_color) VALUES ('Testing', 'Quality assurance and testing for system reliability and performance', '#FF00FF');
INSERT INTO task_categories (category_name, category_description, category_color) VALUES ('DevOps', 'Infrastructure and deployment tasks for system operations', '#00FFFF');

COMMIT;