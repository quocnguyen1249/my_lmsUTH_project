-- V6: COURSE SECTIONS AND LECTURER ASSIGNMENT
CREATE TABLE course_sections (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_id BIGINT NOT NULL,
    semester_id BIGINT NOT NULL,
    lecturer_id BIGINT NOT NULL,
    section_code VARCHAR(40) NOT NULL,
    capacity INT UNSIGNED NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    registration_start_at DATETIME(6) NULL,
    registration_end_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_course_sections_code UNIQUE (section_code),
    CONSTRAINT fk_course_sections_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_course_sections_semester
        FOREIGN KEY (semester_id) REFERENCES semesters(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_course_sections_lecturer
        FOREIGN KEY (lecturer_id) REFERENCES lecturers(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_course_sections_capacity CHECK (capacity > 0),
    CONSTRAINT chk_course_sections_registration_dates CHECK (
        registration_start_at IS NULL OR registration_end_at IS NULL
        OR registration_end_at > registration_start_at
    ),
    INDEX idx_course_sections_course_semester (course_id, semester_id),
    INDEX idx_course_sections_lecturer_id (lecturer_id),
    INDEX idx_course_sections_semester_id (semester_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
