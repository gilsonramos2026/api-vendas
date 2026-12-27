CREATE TABLE accounts_receivable (
    id BIGSERIAL PRIMARY KEY,
    description VARCHAR(255) NOT NULL,
    status VARCHAR(30) NOT NULL,
    due_date DATE NOT NULL,
    payment_date DATE,
    total_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2),
    person_id BIGINT NOT NULL REFERENCES person (id)
);

CREATE INDEX idx_accounts_receivable_person_id ON accounts_receivable (person_id);
CREATE INDEX idx_accounts_receivable_status_due_date ON accounts_receivable (status, due_date);
