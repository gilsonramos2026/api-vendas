CREATE TABLE discount_coupon (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    fixed_discount_amount NUMERIC(12, 2),
    discount_percentage NUMERIC(5, 2)
);
