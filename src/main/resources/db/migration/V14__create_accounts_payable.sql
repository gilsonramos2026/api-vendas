CREATE TABLE accounts_payable (
    id BIGSERIAL PRIMARY KEY,
    description VARCHAR(255) NOT NULL,
    status VARCHAR(30) NOT NULL,
    due_date DATE NOT NULL,
    payment_date DATE,
    total_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2),
    person_id BIGINT NOT NULL REFERENCES person (id),
    supplier_id BIGINT REFERENCES person (id)
);

CREATE INDEX idx_accounts_payable_person_id ON accounts_payable (person_id);
CREATE INDEX idx_accounts_payable_supplier_id ON accounts_payable (supplier_id);
CREATE INDEX idx_accounts_payable_status_due_date ON accounts_payable (status, due_date);
