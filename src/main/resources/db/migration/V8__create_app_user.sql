CREATE TABLE app_user (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    password_updated_at DATE,
    person_id BIGINT UNIQUE REFERENCES person (id)
);
