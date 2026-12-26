CREATE TABLE tracking_status (
    id BIGSERIAL PRIMARY KEY,
    distribution_center VARCHAR(150),
    city VARCHAR(100),
    state VARCHAR(2),
    status VARCHAR(80) NOT NULL,
    online_store_order_id BIGINT NOT NULL REFERENCES online_store_order (id) ON DELETE CASCADE
);

CREATE INDEX idx_tracking_status_order_id ON tracking_status (online_store_order_id);
