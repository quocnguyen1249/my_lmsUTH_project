-- V9: E-BOOKS, AUTHORS, CATEGORIES AND FILE METADATA
CREATE TABLE ebook_authors (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    biography TEXT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_ebook_authors_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ebook_categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_ebook_categories_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ebooks (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    isbn VARCHAR(20) NULL,
    description TEXT NULL,
    publisher VARCHAR(150) NULL,
    publication_date DATE NULL,
    language_code VARCHAR(10) NULL,
    cover_image_url VARCHAR(500) NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT uk_ebooks_isbn UNIQUE (isbn)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ebook_author_map (
    ebook_id BIGINT NOT NULL,
    author_id BIGINT NOT NULL,
    PRIMARY KEY (ebook_id, author_id),
    CONSTRAINT fk_ebook_author_map_ebook
        FOREIGN KEY (ebook_id) REFERENCES ebooks(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ebook_author_map_author
        FOREIGN KEY (author_id) REFERENCES ebook_authors(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_ebook_author_map_author (author_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ebook_category_map (
    ebook_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    PRIMARY KEY (ebook_id, category_id),
    CONSTRAINT fk_ebook_category_map_ebook
        FOREIGN KEY (ebook_id) REFERENCES ebooks(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ebook_category_map_category
        FOREIGN KEY (category_id) REFERENCES ebook_categories(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_ebook_category_map_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ebook_files (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ebook_id BIGINT NOT NULL,
    file_url VARCHAR(1000) NOT NULL,
    file_format VARCHAR(20) NOT NULL,
    file_size_bytes BIGINT UNSIGNED NULL,
    version_number INT UNSIGNED NOT NULL DEFAULT 1,
    is_primary BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_ebook_files_ebook
        FOREIGN KEY (ebook_id) REFERENCES ebooks(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uk_ebook_files_version UNIQUE (ebook_id, version_number),
    INDEX idx_ebook_files_ebook_id (ebook_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
