DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_user;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    manager_id INT,
    floor_number INT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INT,
    status VARCHAR(50),
    priority_level INT,
    internal_code VARCHAR(20),
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES company_departments(department_id)
);
CREATE TABLE project_categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100),
    parent_category_id INT,
    description TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description VARCHAR(255),
    assigned_date DATE,
    is_lead BOOLEAN,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    assigned_to INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    difficulty_rating INT,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    commenter_id INT,
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_commenter FOREIGN KEY (commenter_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    category_id INT,
    assignment_date DATE,
    notes TEXT,
    approved_by INT,
    CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignment_category FOREIGN KEY (category_id) REFERENCES project_categories(category_id),
    CONSTRAINT fk_approver FOREIGN KEY (approved_by) REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_manager;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN head_office_bool BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_categories ADD COLUMN sort_order INT;
ALTER TABLE project_assignments ADD COLUMN priority_sequence INT;
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_dept_manager ON company_departments(manager_id);
CREATE INDEX idx_project_department ON projects(department_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_employee ON project_members(employee_id);
CREATE INDEX idx_assignment_category ON project_assignments(category_id);
CREATE INDEX idx_task_completed ON project_tasks(completed);
CREATE INDEX idx_employee_lname ON employees(last_name);
CREATE INDEX idx_project_priority ON projects(priority_level);
CREATE INDEX idx_dept_name ON company_departments(department_name);
CREATE INDEX idx_commenter_id ON task_comments(commenter_id);