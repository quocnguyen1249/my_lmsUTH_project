-- V7: COURSE REGISTRATIONS AND GRADE COMPONENTS
CREATE TABLE registrations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_section_id BIGINT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'REGISTERED',
    registered_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    cancelled_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_registrations_student_section UNIQUE (student_id, course_section_id),
    CONSTRAINT uk_registrations_id_section UNIQUE (id, course_section_id),
    CONSTRAINT fk_registrations_student
        FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_registrations_course_section
        FOREIGN KEY (course_section_id) REFERENCES course_sections(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_registrations_course_section_status (course_section_id, status),
    INDEX idx_registrations_student_id (student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE grade_components (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_section_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2) NOT NULL,
    max_score DECIMAL(6,2) NOT NULL DEFAULT 10.00,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_grade_components_section_name UNIQUE (course_section_id, name),
    CONSTRAINT uk_grade_components_id_section UNIQUE (id, course_section_id),
    CONSTRAINT fk_grade_components_course_section
        FOREIGN KEY (course_section_id) REFERENCES course_sections(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_grade_components_weight CHECK (weight > 0 AND weight <= 100),
    CONSTRAINT chk_grade_components_max_score CHECK (max_score > 0),
    INDEX idx_grade_components_course_section (course_section_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE grades (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    registration_id BIGINT NOT NULL,
    course_section_id BIGINT NOT NULL,
    grade_component_id BIGINT NOT NULL,
    score DECIMAL(6,2) NULL,
    feedback VARCHAR(500) NULL,
    graded_by_lecturer_id BIGINT NULL,
    graded_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_grades_registration_component UNIQUE (registration_id, grade_component_id),
    CONSTRAINT fk_grades_registration_section
        FOREIGN KEY (registration_id, course_section_id)
        REFERENCES registrations(id, course_section_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_grades_component_section
        FOREIGN KEY (grade_component_id, course_section_id)
        REFERENCES grade_components(id, course_section_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_grades_lecturer
        FOREIGN KEY (graded_by_lecturer_id) REFERENCES lecturers(id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_grades_score CHECK (score IS NULL OR (score >= 0 AND score <= 100)),
    INDEX idx_grades_course_section (course_section_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
