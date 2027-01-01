-- V8: CLASSROOMS AND COURSE SECTION SCHEDULES
CREATE TABLE classrooms (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    building VARCHAR(100) NOT NULL,
    room_code VARCHAR(30) NOT NULL,
    capacity INT UNSIGNED NOT NULL,
    room_type VARCHAR(30) NOT NULL DEFAULT 'CLASSROOM',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_classrooms_building_room UNIQUE (building, room_code),
    CONSTRAINT chk_classrooms_capacity CHECK (capacity > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE schedules (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_section_id BIGINT NOT NULL,
    classroom_id BIGINT NOT NULL,
    day_of_week TINYINT NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    effective_from DATE NOT NULL,
    effective_until DATE NOT NULL,
    schedule_type VARCHAR(20) NOT NULL DEFAULT 'REGULAR',
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_schedules_course_section
        FOREIGN KEY (course_section_id) REFERENCES course_sections(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_schedules_classroom
        FOREIGN KEY (classroom_id) REFERENCES classrooms(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_schedules_day CHECK (day_of_week BETWEEN 1 AND 7),
    CONSTRAINT chk_schedules_time CHECK (end_time > start_time),
    CONSTRAINT chk_schedules_dates CHECK (effective_until >= effective_from),
    INDEX idx_schedules_course_section (course_section_id),
    INDEX idx_schedules_classroom_day_time (classroom_id, day_of_week, start_time, end_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
