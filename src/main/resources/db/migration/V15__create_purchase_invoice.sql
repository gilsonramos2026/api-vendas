CREATE TABLE purchase_invoice (
    id BIGSERIAL PRIMARY KEY,
    invoice_number VARCHAR(50) NOT NULL,
    invoice_series VARCHAR(20),
    notes TEXT,
    total_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2),
    icms_amount NUMERIC(12, 2),
    purchase_date DATE NOT NULL,
    person_id BIGINT REFERENCES person (id),
    accounts_payable_id BIGINT REFERENCES accounts_payable (id)
);

CREATE INDEX idx_purchase_invoice_person_id ON purchase_invoice (person_id);
CREATE INDEX idx_purchase_invoice_accounts_payable_id ON purchase_invoice (accounts_payable_id);
