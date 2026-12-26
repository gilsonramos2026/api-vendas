CREATE TABLE online_store_order (
    id BIGSERIAL PRIMARY KEY,
    person_id BIGINT NOT NULL REFERENCES person (id),
    shipping_address_id BIGINT NOT NULL REFERENCES address (id),
    billing_address_id BIGINT NOT NULL REFERENCES address (id),
    total_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2),
    payment_method_id BIGINT NOT NULL REFERENCES payment_method (id),
    discount_coupon_id BIGINT REFERENCES discount_coupon (id),
    shipping_cost NUMERIC(12, 2),
    delivery_days INTEGER,
    order_date DATE NOT NULL,
    delivery_date DATE
);

CREATE INDEX idx_online_store_order_person_id ON online_store_order (person_id);
CREATE INDEX idx_online_store_order_order_date ON online_store_order (order_date);
