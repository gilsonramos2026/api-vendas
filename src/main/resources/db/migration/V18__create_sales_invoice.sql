CREATE TABLE sales_invoice (
    id BIGSERIAL PRIMARY KEY,
    number VARCHAR(50),
    series VARCHAR(20),
    type VARCHAR(30),
    xml TEXT,
    pdf TEXT,
    online_store_order_id BIGINT UNIQUE REFERENCES online_store_order (id) ON DELETE CASCADE
);
