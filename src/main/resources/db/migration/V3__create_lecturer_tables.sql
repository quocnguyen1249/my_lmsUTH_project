-- V3: LECTURER PROFILE
CREATE TABLE lecturers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    lecturer_code VARCHAR(30) NOT NULL,
    academic_title VARCHAR(100) NULL,
    specialization VARCHAR(150) NULL,
    office_location VARCHAR(100) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_lecturers_user_id UNIQUE (user_id),
    CONSTRAINT uk_lecturers_lecturer_code UNIQUE (lecturer_code),
    CONSTRAINT fk_lecturers_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lecturers_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_lecturers_department_id (department_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
