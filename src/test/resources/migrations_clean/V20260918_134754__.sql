DROP TABLE IF EXISTS "public"."audit_logs";
DROP TABLE IF EXISTS "public"."user_profiles";
DROP TABLE IF EXISTS "public"."transactions";
DROP TABLE IF EXISTS "public"."accounts";
DROP TABLE IF EXISTS "public"."users";
DROP USER IF EXISTS "app_service_user";

CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "public"."users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "public"."accounts" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL REFERENCES "public"."users" ("id"),
    "account_number" VARCHAR(50) NOT NULL,
    "balance" NUMERIC(19, 4) DEFAULT 0.0000,
    "currency" VARCHAR(3) DEFAULT 'USD',
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "public"."transactions" (
    "id" SERIAL PRIMARY KEY,
    "account_id" INTEGER NOT NULL REFERENCES "public"."accounts" ("id"),
    "amount" NUMERIC(19, 4) NOT NULL,
    "transaction_type" VARCHAR(20) NOT NULL,
    "reference_id" UUID,
    "processed_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "public"."user_profiles" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL UNIQUE REFERENCES "public"."users" ("id"),
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "bio" TEXT,
    "phone_number" VARCHAR(20)
);

CREATE TABLE "public"."audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "event_name" VARCHAR(100),
    "entity_name" VARCHAR(100),
    "entity_id" INTEGER,
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA "public" TO "app_service_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA "public" TO "app_service_user";

INSERT INTO "public"."users" ("username", "email") VALUES ('admin_user', 'admin@example.com');
INSERT INTO "public"."users" ("username", "email") VALUES ('service_account', 'service@example.com');
INSERT INTO "public"."user_profiles" ("user_id", "first_name", "last_name") VALUES (1, 'System', 'Admin');
INSERT INTO "public"."accounts" ("user_id", "account_number", "balance") VALUES (1, 'ACC000001', 1500.50);
INSERT INTO "public"."transactions" ("account_id", "amount", "transaction_type") VALUES (1, 1500.50, 'DEPOSIT');

ALTER TABLE "public"."users" ADD COLUMN "login_count" INTEGER DEFAULT 0;
ALTER TABLE "public"."users" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."accounts" ADD COLUMN "status" VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE "public"."transactions" ADD COLUMN "description" TEXT;
ALTER TABLE "public"."user_profiles" ADD COLUMN "preferred_language" VARCHAR(5);
ALTER TABLE "public"."audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "public"."users" ADD COLUMN "temp_flag" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "interest_rate" NUMERIC(5, 4) DEFAULT 0.0000;
ALTER TABLE "public"."transactions" ADD COLUMN "is_reversed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."user_profiles" ADD COLUMN "notification_enabled" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "severity" INTEGER DEFAULT 1;
ALTER TABLE "public"."users" ADD COLUMN "failed_login_attempts" INTEGER DEFAULT 0;
ALTER TABLE "public"."accounts" ADD COLUMN "branch_code" VARCHAR(10);
ALTER TABLE "public"."transactions" ADD COLUMN "merchant_id" VARCHAR(50);
ALTER TABLE "public"."user_profiles" ADD COLUMN "address_line1" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "public"."users" ADD COLUMN "password_hash" TEXT;
ALTER TABLE "public"."accounts" ADD COLUMN "opened_at" DATE DEFAULT CURRENT_DATE;
ALTER TABLE "public"."transactions" ADD COLUMN "fee_amount" NUMERIC(19, 4) DEFAULT 0;
ALTER TABLE "public"."user_profiles" ADD COLUMN "city" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "request_id" UUID;
ALTER TABLE "public"."users" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "is_frozen" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."transactions" ADD COLUMN "category" VARCHAR(50);
ALTER TABLE "public"."user_profiles" ADD COLUMN "postal_code" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "public"."users" ADD COLUMN "mfa_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "product_type" VARCHAR(50);
ALTER TABLE "public"."transactions" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "public"."user_profiles" ADD COLUMN "country" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "action_taken" TEXT;
ALTER TABLE "public"."users" ADD COLUMN "terms_accepted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "closure_date" DATE;
ALTER TABLE "public"."transactions" ADD COLUMN "tax_amount" NUMERIC(19, 4) DEFAULT 0;
ALTER TABLE "public"."user_profiles" ADD COLUMN "website_url" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "module" VARCHAR(50);
ALTER TABLE "public"."users" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "daily_limit" NUMERIC(19, 4) DEFAULT 5000.00;
ALTER TABLE "public"."transactions" ADD COLUMN "location" VARCHAR(100);
ALTER TABLE "public"."user_profiles" ADD COLUMN "avatar_url" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "error_code" VARCHAR(20);
ALTER TABLE "public"."users" ADD COLUMN "recovery_email" VARCHAR(255);
ALTER TABLE "public"."accounts" ADD COLUMN "maintenance_fee" NUMERIC(19, 4) DEFAULT 0;
ALTER TABLE "public"."transactions" ADD COLUMN "clearing_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."user_profiles" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "public"."audit_logs" ADD COLUMN "data_snapshot" TEXT;
ALTER TABLE "public"."users" ADD COLUMN "security_question" TEXT;
ALTER TABLE "public"."accounts" ADD COLUMN "is_joint" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."transactions" ADD COLUMN "note" TEXT;
ALTER TABLE "public"."user_profiles" ADD COLUMN "gender" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "is_system_generated" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."users" ADD COLUMN "last_password_change" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."accounts" ADD COLUMN "auto_renew" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."transactions" ADD COLUMN "batch_id" VARCHAR(50);
ALTER TABLE "public"."user_profiles" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "correlation_id" VARCHAR(100);
ALTER TABLE "public"."users" ADD COLUMN "oauth_provider" VARCHAR(50);
ALTER TABLE "public"."accounts" ADD COLUMN "grace_period_days" INTEGER DEFAULT 30;
ALTER TABLE "public"."transactions" ADD COLUMN "vendor_name" VARCHAR(100);
ALTER TABLE "public"."user_profiles" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "trace_id" VARCHAR(100);
ALTER TABLE "public"."users" ADD COLUMN "signup_ip" VARCHAR(45);
ALTER TABLE "public"."accounts" ADD COLUMN "monthly_statement_enabled" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."transactions" ADD COLUMN "reconciliation_flag" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."user_profiles" ADD COLUMN "company_name" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."users" ADD COLUMN "last_activity" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."accounts" ADD COLUMN "minimum_balance" NUMERIC(19, 4) DEFAULT 0;
ALTER TABLE "public"."transactions" ADD COLUMN "auth_code" VARCHAR(50);
ALTER TABLE "public"."user_profiles" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "event_type" VARCHAR(50);
ALTER TABLE "public"."users" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "public"."accounts" ADD COLUMN "next_billing_date" DATE;
ALTER TABLE "public"."transactions" ADD COLUMN "external_reference" VARCHAR(100);
ALTER TABLE "public"."user_profiles" ADD COLUMN "office_location" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "application_version" VARCHAR(20);
ALTER TABLE "public"."users" ADD COLUMN "is_deactivated" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "previous_balance" NUMERIC(19, 4) DEFAULT 0;
ALTER TABLE "public"."transactions" ADD COLUMN "transaction_origin" VARCHAR(50);
ALTER TABLE "public"."user_profiles" ADD COLUMN "work_phone" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "retry_count" INTEGER DEFAULT 0;
ALTER TABLE "public"."users" ADD COLUMN "preferred_theme" VARCHAR(20);
ALTER TABLE "public"."accounts" ADD COLUMN "penalty_rate" NUMERIC(5, 4) DEFAULT 0.0000;
ALTER TABLE "public"."transactions" ADD COLUMN "is_pending" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."user_profiles" ADD COLUMN "emergency_contact" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "environment" VARCHAR(20);
ALTER TABLE "public"."users" ADD COLUMN "is_staff" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "is_frozen_until" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."transactions" ADD COLUMN "approval_status" VARCHAR(20);
ALTER TABLE "public"."user_profiles" ADD COLUMN "emergency_phone" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "log_level" VARCHAR(10);
ALTER TABLE "public"."users" ADD COLUMN "account_owner_id" INTEGER;
ALTER TABLE "public"."accounts" ADD COLUMN "last_interest_applied" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."transactions" ADD COLUMN "currency_conversion_rate" NUMERIC(19, 6) DEFAULT 1.000000;
ALTER TABLE "public"."user_profiles" ADD COLUMN "social_security_number" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "execution_time_ms" INTEGER;
ALTER TABLE "public"."users" ADD COLUMN "session_timeout_minutes" INTEGER DEFAULT 30;
ALTER TABLE "public"."accounts" ADD COLUMN "statement_email" VARCHAR(255);
ALTER TABLE "public"."transactions" ADD COLUMN "ledger_account_id" INTEGER;
ALTER TABLE "public"."user_profiles" ADD COLUMN "membership_level" VARCHAR(50);
ALTER TABLE "public"."audit_logs" ADD COLUMN "client_id" VARCHAR(50);
ALTER TABLE "public"."users" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."accounts" ADD COLUMN "withdrawal_limit" NUMERIC(19, 4) DEFAULT 1000.00;
ALTER TABLE "public"."transactions" ADD COLUMN "original_currency" VARCHAR(3);
ALTER TABLE "public"."user_profiles" ADD COLUMN "profile_status" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "operation_type" VARCHAR(20);
ALTER TABLE "public"."users" ADD COLUMN "deactivation_reason" TEXT;
ALTER TABLE "public"."accounts" ADD COLUMN "is_hidden" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."transactions" ADD COLUMN "is_error" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."user_profiles" ADD COLUMN "alias" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "server_name" VARCHAR(100);
ALTER TABLE "public"."users" ADD COLUMN "is_public_profile" BOOLEAN DEFAULT TRUE;