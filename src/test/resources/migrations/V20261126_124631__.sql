DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    client_name VARCHAR(255),
    budget_allocated INTEGER,
    owner_id INT REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(id),
    bio TEXT,
    linkedin_url VARCHAR(500),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    years_of_experience INT,
    certification_level VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    estimated_hours INT,
    status VARCHAR(50),
    difficulty_rating INT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);

INSERT INTO departments (name, code, budget, office_location, description) 
VALUES ('Engineering', 'ENG', 5000000, 'Building A', 'Software and Hardware Development');
INSERT INTO departments (name, code, budget, office_location, description) 
VALUES ('Human Resources', 'HR', 1000000, 'Building B', 'Recruitment and Personnel Management');
INSERT INTO departments (name, code, budget, office_location, description) 
VALUES ('Sales', 'SLS', 2000000, 'Building C', 'Global Sales Operations');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 85000, 'HR Manager');

INSERT INTO projects (title, status, client_name, budget_allocated) 
VALUES ('Cloud Migration', 'IN_PROGRESS', 'GlobalCorp', 150000);
INSERT INTO projects (title, status, client_name, budget_allocated) 
VALUES ('New Website', 'PLANNED', 'LocalShop', 25000);

COMMENT ON TABLE employees IS 'Stores core personnel information';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON TABLE projects IS 'Tracks lifecycle of client-facing projects';

CREATE INDEX idx_employee_department ON employees(department_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_department_code ON departments(code);