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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_project ON project_members(project_id);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, preferences) VALUES ('admin', 'admin@sys.com', 'dark_mode');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha', 'Primary Project', 50000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Initialization', 5);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN version_code TEXT;
ALTER TABLE projects ADD COLUMN department_tag TEXT;
ALTER TABLE projects ADD COLUMN visibility TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN migration_status TEXT;
ALTER TABLE projects ADD COLUMN external_ref TEXT;
ALTER TABLE projects ADD COLUMN project_lead TEXT;
ALTER TABLE projects ADD COLUMN project_sponsor TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT;
ALTER TABLE projects ADD COLUMN timezone_ref TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN wiki_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN daily_digest BOOLEAN;
ALTER TABLE project_members ADD COLUMN weekly_summary BOOLEAN;
ALTER TABLE project_members ADD COLUMN alert_critical BOOLEAN;
ALTER TABLE project_members ADD COLUMN alert_warning BOOLEAN;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN;
ALTER TABLE project_members ADD COLUMN working_hours_start TIME;
ALTER TABLE project_members ADD COLUMN working_hours_end TIME;
ALTER TABLE project_members ADD COLUMN primary_skill TEXT;
ALTER TABLE project_members ADD COLUMN secondary_skill TEXT;
ALTER TABLE project_members ADD COLUMN years_of_exp INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT;
ALTER TABLE project_members ADD COLUMN background_check_date DATE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN website_url TEXT;
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN language_pref TEXT;
ALTER TABLE users ADD COLUMN authentication_method TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN;
ALTER TABLE users ADD COLUMN newsletter_sub BOOLEAN;
ALTER TABLE users ADD COLUMN feedback_consent BOOLEAN;
ALTER TABLE users ADD COLUMN data_sharing_consent BOOLEAN;
ALTER TABLE users ADD COLUMN support_level TEXT;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address TEXT;
ALTER TABLE users ADD COLUMN device_id TEXT;
ALTER TABLE users ADD COLUMN api_key_hash TEXT;
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer_hash TEXT;
ALTER TABLE users ADD COLUMN session_timeout INTEGER;
ALTER TABLE users ADD COLUMN theme_settings TEXT;
ALTER TABLE users ADD COLUMN keyboard_shortcuts BOOLEAN;
ALTER TABLE users ADD COLUMN auto_save_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN push_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN sms_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN voice_notifications BOOLEAN;
ALTER TABLE users ADD COLUMN holiday_mode BOOLEAN;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE users ADD COLUMN desk_location TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE users ADD COLUMN blood_type TEXT;
ALTER TABLE users ADD COLUMN health_notes TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE users ADD COLUMN start_date DATE;
ALTER TABLE users ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN salary_grade TEXT;
ALTER TABLE users ADD COLUMN bonus_tier TEXT;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN disciplinary_record TEXT;
ALTER TABLE users ADD COLUMN training_completed TEXT;
ALTER TABLE users ADD COLUMN skills_assessment TEXT;
ALTER TABLE users ADD COLUMN career_path_notes TEXT;
ALTER TABLE users ADD COLUMN mentor_id INTEGER;
ALTER TABLE users ADD COLUMN mentee_id INTEGER;
ALTER TABLE users ADD COLUMN internal_rank TEXT;
ALTER TABLE users ADD COLUMN public_profile BOOLEAN;
ALTER TABLE users ADD COLUMN hide_email BOOLEAN;
ALTER TABLE users ADD COLUMN hide_phone BOOLEAN;
ALTER TABLE users ADD COLUMN visibility_group TEXT;
ALTER TABLE users ADD COLUMN custom_metadata TEXT;
ALTER TABLE users ADD COLUMN data_retention_policy TEXT;
ALTER TABLE users ADD COLUMN legal_hold_status BOOLEAN;
ALTER TABLE users ADD COLUMN audit_user_id INTEGER;
ALTER TABLE users ADD COLUMN system_role TEXT;
ALTER TABLE users ADD COLUMN oauth_provider TEXT;
ALTER TABLE users ADD COLUMN oauth_uid TEXT;
ALTER TABLE users ADD COLUMN registration_ip TEXT;
ALTER TABLE users ADD COLUMN affiliate_id TEXT;
ALTER TABLE users ADD COLUMN referral_code TEXT;
ALTER TABLE users ADD COLUMN partner_id INTEGER;
ALTER TABLE users ADD COLUMN status_code TEXT;
ALTER TABLE users ADD COLUMN verification_status TEXT;
ALTER TABLE users ADD COLUMN identity_proof TEXT;
ALTER TABLE users ADD COLUMN flag_reason TEXT;
ALTER TABLE users ADD COLUMN flag_date TIMESTAMP;
ALTER TABLE users ADD COLUMN flag_by INTEGER;
ALTER TABLE users ADD COLUMN note_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN thread_id INTEGER;
ALTER TABLE users ADD COLUMN folder_id INTEGER;
ALTER TABLE users ADD COLUMN tag_list TEXT;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_suspended BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN sync_token TEXT;
ALTER TABLE users ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE users ADD COLUMN migration_version INTEGER;
ALTER TABLE users ADD COLUMN checksum TEXT;
ALTER TABLE users ADD COLUMN debug_info TEXT;
ALTER TABLE users ADD COLUMN legacy_id INTEGER;
ALTER TABLE users ADD COLUMN original_source TEXT;
ALTER TABLE users ADD COLUMN import_batch_id INTEGER;
ALTER TABLE users ADD COLUMN geo_region TEXT;
ALTER TABLE users ADD COLUMN time_spent_in_app INTEGER;
ALTER TABLE users ADD COLUMN last_active_module TEXT;
ALTER TABLE users ADD COLUMN preferred_view_layout TEXT;
ALTER TABLE users ADD COLUMN density_setting TEXT;
ALTER TABLE users ADD COLUMN accessibility_mode BOOLEAN;
ALTER TABLE users ADD COLUMN high_contrast BOOLEAN;
ALTER TABLE users ADD COLUMN font_size_pref INTEGER;
ALTER TABLE users ADD COLUMN sound_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN volume_level INTEGER;
ALTER TABLE users ADD COLUMN animation_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN background_image_path TEXT;
ALTER TABLE users ADD COLUMN avatar_type TEXT;
ALTER TABLE users ADD COLUMN personal_motto TEXT;
ALTER TABLE users ADD COLUMN custom_css TEXT;
ALTER TABLE users ADD COLUMN custom_js TEXT;
ALTER TABLE users ADD COLUMN widget_layout TEXT;
ALTER TABLE users ADD COLUMN dashboard_id INTEGER;
ALTER TABLE users ADD COLUMN quick_links TEXT;
ALTER TABLE users ADD COLUMN recent_items TEXT;
ALTER TABLE users ADD COLUMN favorite_projects TEXT;
ALTER TABLE users ADD COLUMN search_history TEXT;
ALTER TABLE users ADD COLUMN filter_presets TEXT;
ALTER TABLE users ADD COLUMN export_settings TEXT;
ALTER TABLE users ADD COLUMN report_permissions TEXT;
ALTER TABLE users ADD COLUMN api_rate_limit INTEGER;
ALTER TABLE users ADD COLUMN webhook_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN callback_url TEXT;
ALTER TABLE users ADD COLUMN token_expiry_minutes INTEGER;
ALTER TABLE users ADD COLUMN refresh_token_rotation BOOLEAN;
ALTER TABLE users ADD COLUMN concurrent_sessions_limit INTEGER;
ALTER TABLE users ADD COLUMN ip_restriction_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN geo_blocking_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN vpn_allowed BOOLEAN;
ALTER TABLE users ADD COLUMN proxy_allowed BOOLEAN;
ALTER TABLE users ADD COLUMN tor_blocked BOOLEAN;
ALTER TABLE users ADD COLUMN user_agent_check BOOLEAN;
ALTER TABLE users ADD COLUMN brute_force_protection BOOLEAN;
ALTER TABLE users ADD COLUMN password_rotation_days INTEGER;
ALTER TABLE users ADD COLUMN complexity_check_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN history_check_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN force_reauth_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN mfa_enforced BOOLEAN;
ALTER TABLE users ADD COLUMN sso_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN sso_provider_id TEXT;
ALTER TABLE users ADD COLUMN sso_user_identity TEXT;
ALTER TABLE users ADD COLUMN sso_last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN cert_based_auth BOOLEAN;
ALTER TABLE users ADD COLUMN hardware_token_id TEXT;
ALTER TABLE users ADD COLUMN biometric_id TEXT;
ALTER TABLE users ADD COLUMN device_fingerprint TEXT;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE users ADD COLUMN password_hint TEXT;
ALTER TABLE users ADD COLUMN recovery_codes_used BOOLEAN;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE users ADD COLUMN login_fail_count INTEGER;
ALTER TABLE users ADD COLUMN last_login_ip TEXT;
ALTER TABLE users ADD COLUMN registration_date TIMESTAMP;
ALTER TABLE users ADD COLUMN last_update_date TIMESTAMP;
ALTER TABLE users ADD COLUMN created_by_admin_id INTEGER;
ALTER TABLE users ADD COLUMN modified_by_admin_id INTEGER;
ALTER TABLE users ADD COLUMN record_origin TEXT;
ALTER TABLE users ADD COLUMN system_internal_note TEXT;
ALTER TABLE users ADD COLUMN status_history TEXT;
ALTER TABLE users ADD COLUMN migration_audit_log TEXT;
ALTER TABLE users ADD COLUMN archive_reason TEXT;
ALTER TABLE users ADD COLUMN deletion_reason TEXT;
ALTER TABLE users ADD COLUMN reactivation_date TIMESTAMP;
ALTER TABLE users ADD COLUMN last_password_error TIMESTAMP;
ALTER TABLE users ADD COLUMN secondary_email_verified BOOLEAN;
ALTER TABLE users ADD COLUMN contact_preference_list TEXT;
ALTER TABLE users ADD COLUMN data_export_requested BOOLEAN;
ALTER TABLE users ADD COLUMN data_export_date TIMESTAMP;
ALTER TABLE users ADD COLUMN privacy_settings_version INTEGER;
ALTER TABLE users ADD COLUMN user_level_id INTEGER;
ALTER TABLE users ADD COLUMN badge_list TEXT;
ALTER TABLE users ADD COLUMN achievement_points INTEGER;
ALTER TABLE users ADD COLUMN streak_count INTEGER;
ALTER TABLE users ADD COLUMN daily_goal_progress INTEGER;
ALTER TABLE users ADD COLUMN learning_track_id INTEGER;
ALTER TABLE users ADD COLUMN skill_mastery_json TEXT;
ALTER TABLE users ADD COLUMN peer_feedback_score FLOAT;
ALTER TABLE users ADD COLUMN peer_feedback_count INTEGER;
ALTER TABLE users ADD COLUMN project_contribution_score FLOAT;
ALTER TABLE users ADD COLUMN external_contributor_status BOOLEAN;
ALTER TABLE users ADD COLUMN vendor_id INTEGER;
ALTER TABLE users ADD COLUMN contractor_end_date DATE;
ALTER TABLE users ADD COLUMN client_id INTEGER;
ALTER TABLE users ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE users ADD COLUMN assigned_team_id INTEGER;
ALTER TABLE users ADD COLUMN internal_department_id INTEGER;
ALTER TABLE users ADD COLUMN physical_access_id TEXT;
ALTER TABLE users ADD COLUMN asset_assignment_id TEXT;
ALTER TABLE users ADD COLUMN laptop_serial_number TEXT;
ALTER TABLE users ADD COLUMN phone_model_number TEXT;
ALTER TABLE users ADD COLUMN network_access_level TEXT;
ALTER TABLE users ADD COLUMN server_access_rights TEXT;
ALTER TABLE users ADD COLUMN email_alias TEXT;
ALTER TABLE users ADD COLUMN calendar_sync_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN vcs_account_id TEXT;
ALTER TABLE users ADD COLUMN ci_cd_role TEXT;
ALTER TABLE users ADD COLUMN cloud_provider_account TEXT;
ALTER TABLE users ADD COLUMN database_access_role TEXT;
ALTER TABLE users ADD COLUMN slack_username TEXT;
ALTER TABLE users ADD COLUMN jira_username TEXT;
ALTER TABLE users ADD COLUMN confluence_username TEXT;
ALTER TABLE users ADD COLUMN zoom_id TEXT;
ALTER TABLE users ADD COLUMN teams_id TEXT;
ALTER TABLE users ADD COLUMN office_365_id TEXT;
ALTER TABLE users ADD COLUMN google_workspace_id TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_1 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_2 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_3 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_4 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_5 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_6 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_7 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_8 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_9 TEXT;
ALTER TABLE users ADD COLUMN custom_attribute_10 TEXT;