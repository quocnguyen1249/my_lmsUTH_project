-- V4: ACADEMIC SEMESTERS
CREATE TABLE semesters (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(30) NOT NULL,
    name VARCHAR(100) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    term_number TINYINT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    registration_start_at DATETIME(6) NULL,
    registration_end_at DATETIME(6) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PLANNED',
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_semesters_code UNIQUE (code),
    CONSTRAINT uk_semesters_year_term UNIQUE (academic_year, term_number),
    CONSTRAINT chk_semesters_term_number CHECK (term_number > 0),
    CONSTRAINT chk_semesters_dates CHECK (end_date > start_date),
    CONSTRAINT chk_semesters_registration_dates CHECK (
        registration_start_at IS NULL OR registration_end_at IS NULL
        OR registration_end_at > registration_start_at
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
