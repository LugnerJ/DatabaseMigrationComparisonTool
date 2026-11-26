DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS system_logs;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS db_manager;
CREATE ROLE app_user_role;
CREATE ROLE db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100),
    established_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    floor_count INTEGER DEFAULT 1,
    square_footage INTEGER
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_id INTEGER REFERENCES office_locations(location_id)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_score FLOAT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contribution_percentage FLOAT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    created_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_description TEXT,
    severity_level INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100),
    is_acknowledged BOOLEAN DEFAULT FALSE,
    user_context VARCHAR(100)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN progress_percentage FLOAT DEFAULT 0.0;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN parking_capacity INTEGER;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user_role;
GRANT SELECT ON office_locations TO app_user_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_manager;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_manager;
COMMENT ON TABLE employees IS 'Stores comprehensive employee profile data.';
COMMENT ON TABLE projects IS 'Tracks corporate projects and milestones.';
COMMENT ON COLUMN employees.performance_score IS 'Annual appraisal score ranging from 0.0 to 10.0.';
COMMENT ON COLUMN projects.budget_allocated IS 'Total financial budget allocated for project lifecycle.';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Initial time estimation for task completion.';
COMMENT ON COLUMN project_tasks.actual_hours IS 'Real-world time spent on task completion.';
COMMENT ON TABLE system_logs IS 'Audit trail for system events and error reporting.';
COMMENT ON COLUMN system_logs.severity_level IS 'Ranked 1-5 where 5 is critical error.';
COMMENT ON TABLE office_locations IS 'Corporate physical site configurations.';
COMMENT ON COLUMN office_locations.parking_capacity IS 'Max cars allowed in site parking lot.';
COMMENT ON TABLE departments IS 'Organizational groupings for employees and assets.';
COMMENT ON TABLE project_members IS 'Many-to-many relationship between employees and projects.';
COMMENT ON COLUMN project_members.contribution_percentage IS 'Resource allocation weight for member.';
COMMENT ON COLUMN employees.salary IS 'Current annual base salary in local currency.';
COMMENT ON COLUMN employees.hire_date IS 'Official commencement date of employment.';
COMMENT ON COLUMN projects.status IS 'Current lifecycle state of the project.';
COMMENT ON COLUMN projects.priority IS 'Rank 1 to 10 for business impact.';
COMMENT ON COLUMN system_logs.recorded_at IS 'Precise timestamp of the log entry.';
COMMENT ON COLUMN office_locations.name IS 'Standard building or site name.';
COMMENT ON COLUMN office_locations.address IS 'Full street address of the site.';
COMMENT ON COLUMN departments.dept_name IS 'Name of the business unit.';
COMMENT ON COLUMN departments.budget IS 'Operational budget for department.';