CREATE TABLE individual_person (
    id BIGINT PRIMARY KEY REFERENCES person (id) ON DELETE CASCADE,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    birth_date DATE
);
