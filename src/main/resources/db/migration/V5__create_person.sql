CREATE TABLE person (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(30)
);

CREATE INDEX idx_person_email ON person (email);
