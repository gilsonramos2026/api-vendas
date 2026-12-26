CREATE TABLE online_store_order_item (
    id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES product (id),
    online_store_order_id BIGINT NOT NULL REFERENCES online_store_order (id) ON DELETE CASCADE,
    quantity NUMERIC(12, 3) NOT NULL
);

CREATE INDEX idx_online_store_order_item_order_id ON online_store_order_item (online_store_order_id);
CREATE INDEX idx_online_store_order_item_product_id ON online_store_order_item (product_id);
