DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    office_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    cost_center VARCHAR(50),
    description TEXT
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(dept_id),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(20),
    country VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    years_of_service INTEGER DEFAULT 0,
    performance_rating SMALLINT,
    contract_type VARCHAR(50),
    access_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id),
    priority_level SMALLINT,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(20),
    objective TEXT,
    milestones_count INTEGER DEFAULT 0,
    is_internal BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    completion_percentage REAL
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hourly_rate INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    max_hours_per_week INTEGER,
    team_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    approval_status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours REAL,
    actual_hours REAL,
    status VARCHAR(50),
    difficulty_level SMALLINT,
    notes TEXT,
    dependency_task_id INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(100),
    last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget, office_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (name, location, budget, office_code) VALUES ('Human Resources', 'Building B', 150000.00, 'HR-01');
INSERT INTO departments (name, location, budget, office_code) VALUES ('Marketing', 'Building C', 300000.00, 'MKT-01');
INSERT INTO departments (name, location, budget, office_code) VALUES ('Finance', 'Building D', 400000.00, 'FIN-01');
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('John', 'Doe', 'jdoe@company.com', 'Manager', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Jane', 'Smith', 'jsmith@company.com', 'Developer', 1);
INSERT INTO projects (project_name, status, department_id) VALUES ('Alpha Upgrade', 'In Progress', 1);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN is_publicly_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN hours_remaining REAL;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10)