
-- =========================================
-- V1: CREATE AUTHENTICATION TABLES
-- Database: MySQL 8
-- =========================================

-- 1. ROLES
CREATE TABLE roles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(255),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT uk_roles_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 2. PERMISSIONS
CREATE TABLE permissions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255),

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT uk_permissions_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 3. USERS
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    role_id BIGINT NOT NULL,

    email VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    email_verified BOOLEAN NOT NULL DEFAULT FALSE,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    deleted_at DATETIME(6) NULL,

    CONSTRAINT uk_users_email UNIQUE (email),

    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id)
        REFERENCES roles(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    INDEX idx_users_role_id (role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 4. ROLE_PERMISSIONS
CREATE TABLE role_permissions (
    role_id BIGINT NOT NULL,
    permission_id BIGINT NOT NULL,

    PRIMARY KEY (role_id, permission_id),

    CONSTRAINT fk_role_permissions_role
        FOREIGN KEY (role_id)
        REFERENCES roles(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_role_permissions_permission
        FOREIGN KEY (permission_id)
        REFERENCES permissions(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    INDEX idx_role_permissions_permission_id (permission_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 5. REFRESH_TOKENS
CREATE TABLE refresh_tokens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,

    token_hash CHAR(64) NOT NULL,

    expires_at DATETIME(6) NOT NULL,
    revoked_at DATETIME(6) NULL,

    replaced_by_token_id BIGINT NULL,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),

    CONSTRAINT uk_refresh_tokens_token_hash UNIQUE (token_hash),

    CONSTRAINT fk_refresh_tokens_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_refresh_tokens_replaced_by
        FOREIGN KEY (replaced_by_token_id)
        REFERENCES refresh_tokens(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    INDEX idx_refresh_tokens_user_id (user_id),
    INDEX idx_refresh_tokens_expires_at (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 6. TWO_FACTOR_AUTH
CREATE TABLE two_factor_auth (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,

    secret_ciphertext VARCHAR(512) NULL,

    is_enabled BOOLEAN NOT NULL DEFAULT FALSE,

    confirmed_at DATETIME(6) NULL,
    last_used_time_step BIGINT NULL,

    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),

    CONSTRAINT uk_two_factor_auth_user_id UNIQUE (user_id),

    CONSTRAINT fk_two_factor_auth_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- =========================================
-- INITIAL ROLE DATA
-- =========================================

INSERT INTO roles (name, description) VALUES
('STUDENT', 'Student account'),
('LECTURER', 'Lecturer account'),
('ADMIN', 'Administrator account');

-- =========================================
-- INITIAL PERMISSION DATA
-- =========================================

INSERT INTO permissions (name, description) VALUES
('USER_VIEW', 'View user accounts'),
('USER_CREATE', 'Create user accounts'),
('USER_UPDATE', 'Update user accounts'),
('USER_DELETE', 'Deactivate user accounts'),

('COURSE_VIEW', 'View courses'),
('COURSE_CREATE', 'Create courses'),
('COURSE_UPDATE', 'Update courses'),
('COURSE_DELETE', 'Deactivate courses'),

('REGISTRATION_VIEW', 'View course registrations'),
('REGISTRATION_CREATE', 'Register for courses'),
('REGISTRATION_CANCEL', 'Cancel course registration'),
('REGISTRATION_MANAGE', 'Manage course registrations'),

('SCHEDULE_VIEW', 'View schedules'),
('SCHEDULE_MANAGE', 'Manage schedules'),

('MATERIAL_VIEW', 'View learning materials'),
('MATERIAL_MANAGE', 'Manage learning materials'),

('GRADE_VIEW', 'View grades'),
('GRADE_MANAGE', 'Manage grades'),

('EBOOK_VIEW', 'View e-books'),
('EBOOK_MANAGE', 'Manage e-books'),

('SEMESTER_MANAGE', 'Manage semesters');
-- =========================================
-- INITIAL ROLE PERMISSION DATA
-- =========================================

-- STUDENT
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.name = 'STUDENT'
AND p.name IN (
    'COURSE_VIEW',
    'REGISTRATION_VIEW',
    'REGISTRATION_CREATE',
    'REGISTRATION_CANCEL',
    'SCHEDULE_VIEW',
    'MATERIAL_VIEW',
    'GRADE_VIEW',
    'EBOOK_VIEW'
);

-- LECTURER
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.name = 'LECTURER'
AND p.name IN (
    'COURSE_VIEW',
    'REGISTRATION_VIEW',
    'SCHEDULE_VIEW',
    'MATERIAL_VIEW',
    'MATERIAL_MANAGE',
    'GRADE_VIEW',
    'GRADE_MANAGE',
    'EBOOK_VIEW'
);

-- ADMIN
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.name = 'ADMIN';