-- V10: LEARNING MATERIALS, ASSIGNMENTS AND SUBMISSIONS
CREATE TABLE learning_materials (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_section_id BIGINT NOT NULL,
    uploaded_by_lecturer_id BIGINT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    file_url VARCHAR(1000) NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_type VARCHAR(100) NULL,
    published_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_learning_materials_course_section
        FOREIGN KEY (course_section_id) REFERENCES course_sections(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_learning_materials_lecturer
        FOREIGN KEY (uploaded_by_lecturer_id) REFERENCES lecturers(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_learning_materials_course_section (course_section_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE assignments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_section_id BIGINT NOT NULL,
    created_by_lecturer_id BIGINT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    attachment_url VARCHAR(1000) NULL,
    available_from DATETIME(6) NULL,
    due_at DATETIME(6) NOT NULL,
    max_score DECIMAL(6,2) NOT NULL DEFAULT 10.00,
    allow_late_submission BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_assignments_course_section
        FOREIGN KEY (course_section_id) REFERENCES course_sections(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_assignments_lecturer
        FOREIGN KEY (created_by_lecturer_id) REFERENCES lecturers(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_assignments_max_score CHECK (max_score > 0),
    INDEX idx_assignments_course_section_due (course_section_id, due_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE assignment_submissions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    assignment_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    submission_text TEXT NULL,
    file_url VARCHAR(1000) NULL,
    submitted_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    status VARCHAR(20) NOT NULL DEFAULT 'SUBMITTED',
    score DECIMAL(6,2) NULL,
    feedback VARCHAR(1000) NULL,
    graded_by_lecturer_id BIGINT NULL,
    graded_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_assignment_submissions_assignment_student UNIQUE (assignment_id, student_id),
    CONSTRAINT fk_assignment_submissions_assignment
        FOREIGN KEY (assignment_id) REFERENCES assignments(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_assignment_submissions_student
        FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_assignment_submissions_lecturer
        FOREIGN KEY (graded_by_lecturer_id) REFERENCES lecturers(id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_assignment_submissions_score
        CHECK (score IS NULL OR score >= 0),
    INDEX idx_assignment_submissions_student (student_id),
    INDEX idx_assignment_submissions_assignment (assignment_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
