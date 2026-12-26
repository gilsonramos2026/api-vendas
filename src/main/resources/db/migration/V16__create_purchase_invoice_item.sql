CREATE TABLE purchase_invoice_item (
    id BIGSERIAL PRIMARY KEY,
    purchase_invoice_id BIGINT NOT NULL REFERENCES purchase_invoice (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES product (id),
    quantity NUMERIC(12, 3) NOT NULL
);

CREATE INDEX idx_purchase_invoice_item_invoice_id ON purchase_invoice_item (purchase_invoice_id);
CREATE INDEX idx_purchase_invoice_item_product_id ON purchase_invoice_item (product_id);
