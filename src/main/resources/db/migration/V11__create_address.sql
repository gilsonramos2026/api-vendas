CREATE TABLE address (
    id BIGSERIAL PRIMARY KEY,
    street VARCHAR(200) NOT NULL,
    zip_code VARCHAR(15) NOT NULL,
    number VARCHAR(20),
    complement VARCHAR(100),
    neighborhood VARCHAR(100),
    state VARCHAR(2) NOT NULL,
    city VARCHAR(100) NOT NULL,
    person_id BIGINT NOT NULL REFERENCES person (id) ON DELETE CASCADE,
    address_type VARCHAR(30) NOT NULL
);

CREATE INDEX idx_address_person_id ON address (person_id);
