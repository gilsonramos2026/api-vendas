CREATE TABLE legal_person (
    id BIGINT PRIMARY KEY REFERENCES person (id) ON DELETE CASCADE,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    state_registration VARCHAR(40),
    municipal_registration VARCHAR(40),
    trade_name VARCHAR(150),
    legal_name VARCHAR(150) NOT NULL,
    category VARCHAR(80)
);
