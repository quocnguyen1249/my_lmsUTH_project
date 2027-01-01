-- V5: COURSES AND COURSE PREREQUISITES
CREATE TABLE courses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(30) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    theory_hours SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    practice_hours SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_courses_code UNIQUE (code),
    CONSTRAINT chk_courses_credits CHECK (credits > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE course_prerequisites (
    course_id BIGINT NOT NULL,
    prerequisite_course_id BIGINT NOT NULL,
    is_corequisite BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (course_id, prerequisite_course_id),
    CONSTRAINT chk_course_prerequisites_not_self
        CHECK (course_id <> prerequisite_course_id),
    CONSTRAINT fk_course_prerequisites_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE ON UPDATE RESTRICT,
    CONSTRAINT fk_course_prerequisites_prerequisite
        FOREIGN KEY (prerequisite_course_id) REFERENCES courses(id)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    INDEX idx_course_prerequisites_prerequisite (prerequisite_course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
