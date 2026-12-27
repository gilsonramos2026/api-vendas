CREATE TABLE product_review (
    id BIGSERIAL PRIMARY KEY,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    product_id BIGINT NOT NULL REFERENCES product (id) ON DELETE CASCADE,
    person_id BIGINT NOT NULL REFERENCES person (id) ON DELETE CASCADE
);

CREATE INDEX idx_product_review_product_id ON product_review (product_id);
CREATE INDEX idx_product_review_person_id ON product_review (person_id);
