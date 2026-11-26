DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login_attempt TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    department_code TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_level INTEGER DEFAULT 1,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    task_description TEXT,
    difficulty_rating INTEGER,
    deadline_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags_list TEXT,
    meta_info TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, preferences_data) VALUES ('admin_user', 'admin@corp.internal', '{"theme": "dark"}');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Alpha Initiative', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Initial Setup', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Database Schema Design', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Middleware Implementation', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Authentication Service', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Logging Architecture', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Cache Strategy', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'API Documentation', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'CI/CD Pipeline', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Unit Testing Suite', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Integration Tests', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Performance Monitoring', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Error Handling Framework', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Data Backup Strategy', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Security Audit', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Deployment Scripting', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'User Interface Mockups', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Design System Alignment', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Refactoring Legacy Code', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Dependency Management', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Internationalization', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Access Control Lists', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Rate Limiting', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Load Balancing Setup', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'SSL Certificate Rotation', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'CDN Integration', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Log Aggregation', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Alerting Thresholds', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Storage Optimization', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Query Profiling', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Index Tuning', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Migration Validation', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Environment Variables', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Secret Rotation', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Backup Recovery Test', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Compliance Reporting', 9);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'End-to-end Automation', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Accessibility Review', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Responsive Design Fixes', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Form Validation Logic', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'State Management', 7);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Component Library', 8);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Utility Function Audit', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Code Style Enforcement', 2);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Version Control Flow', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Issue Tracking', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Stakeholder Briefing', 5);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'User Training', 6);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Onboarding Docs', 3);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Post-mortem Analysis', 4);
INSERT INTO project_tasks (project_id, task_name, difficulty_rating) VALUES (1, 'Final Handover', 2);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag TEXT DEFAULT 'v1.0.0';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN permission_mask INTEGER DEFAULT 7;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_members ADD COLUMN working_hours_weekly INTEGER;
ALTER TABLE projects ADD COLUMN visibility_level TEXT DEFAULT 'private';
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE users ADD COLUMN salt_value TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE users ADD COLUMN status_flags INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT DEFAULT 'USD';
ALTER TABLE users ADD COLUMN nickname TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_status TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN primary_skillset TEXT;
ALTER TABLE projects ADD COLUMN growth_target_percent INTEGER;
ALTER TABLE users ADD COLUMN referral_code TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN employment_status TEXT;
ALTER TABLE projects ADD COLUMN migration_status TEXT;
ALTER TABLE users ADD COLUMN language_preference TEXT DEFAULT 'en';
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code TEXT;
ALTER TABLE users ADD COLUMN timezone_offset TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment TEXT;
ALTER TABLE project_members ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code TEXT;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN biometric_key_id TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_number TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern TEXT;
ALTER TABLE projects ADD COLUMN business_unit TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE project_tasks ADD COLUMN feature_flag_key TEXT;
ALTER TABLE project_members ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN industry_sector TEXT;
ALTER TABLE users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN social_links TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN avatar_file_path TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote_worker BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_rating TEXT;
ALTER TABLE users ADD COLUMN password_hash_algorithm TEXT DEFAULT 'argon2id';
ALTER TABLE project_tasks ADD COLUMN estimated_cost_usd NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN preferred_communication_channel TEXT;
ALTER TABLE projects ADD COLUMN portfolio_id INTEGER;
ALTER TABLE users ADD COLUMN login_ip_history TEXT;
ALTER TABLE project_tasks ADD COLUMN linked_document_url TEXT;
ALTER TABLE project_members ADD COLUMN project_access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN target_market_segment TEXT;
ALTER TABLE users ADD COLUMN theme_settings TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN launch_date_estimate TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN source_branch_name TEXT;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN issue_severity_level TEXT;
ALTER TABLE project_members ADD COLUMN time_off_allocation_days INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_protocol_id INTEGER;
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating_average NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN internal_billing_code TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN seniority_date DATE;
ALTER TABLE projects ADD COLUMN reporting_period TEXT;
ALTER TABLE users ADD COLUMN account_type TEXT DEFAULT 'standard';
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN custom_theme_css TEXT;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN preferred_workspace_id INTEGER;
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE users ADD COLUMN active_session_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN validation_error_log TEXT;
ALTER TABLE project_members ADD COLUMN hourly_billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_owner_org_unit TEXT;
ALTER TABLE users ADD COLUMN two_factor_backup_codes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_external_dependency BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN background_check_status TEXT;
ALTER TABLE projects ADD COLUMN strategic_alignment_index INTEGER;
ALTER TABLE users ADD COLUMN profile_visibility_scope TEXT DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN change_request_id INTEGER;
ALTER TABLE project_members ADD COLUMN active_project_assignments_count INTEGER;
ALTER TABLE projects ADD COLUMN governance_policy_version TEXT;
ALTER TABLE users ADD COLUMN organization_hierarchy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_coverage_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN lifecycle_stage_id INTEGER;
ALTER TABLE users ADD COLUMN custom_attribute_json TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_log_json TEXT;
ALTER TABLE project_members ADD COLUMN training_status_json TEXT;
ALTER TABLE projects ADD COLUMN compliance_documentation_link TEXT;
ALTER TABLE users ADD COLUMN last_activity_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN task_metadata_map TEXT;
ALTER TABLE project_members ADD COLUMN capability_tags TEXT;
ALTER TABLE projects ADD COLUMN project_data_archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN public_key_material TEXT;
ALTER TABLE project_tasks ADD COLUMN task_definition_version TEXT;
ALTER TABLE project_members ADD COLUMN resource_group_id INTEGER;
ALTER TABLE projects ADD COLUMN operational_metadata TEXT;