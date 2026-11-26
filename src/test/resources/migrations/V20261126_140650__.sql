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
    code VARCHAR(50) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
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

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_target INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG-01', 'Building A', 500000);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR-01', 'Building B', 100000);
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 80000, 'Junior Engineer');
INSERT INTO projects (title, description, start_date, priority_level, owner_id) VALUES ('Database Migration', 'Migrate to PG 16', '2023-01-01', 1, 1);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours, status) VALUES (1, 2, 'Design Schemas', 20, 'In Progress');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Review the indices');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN participation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verified_by INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archieved_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN custom_json_data TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN mentions VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN validation_log TEXT;
ALTER TABLE task_comments ADD COLUMN deleted_by INTEGER REFERENCES employees(id)