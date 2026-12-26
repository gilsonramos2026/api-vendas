CREATE TABLE product (
    id BIGSERIAL PRIMARY KEY,
    unit_type VARCHAR(20) NOT NULL,
    name VARCHAR(180) NOT NULL,
    description TEXT,
    weight NUMERIC(10, 3),
    width NUMERIC(10, 2),
    height NUMERIC(10, 2),
    depth NUMERIC(10, 2),
    sale_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    stock_alert_quantity INTEGER NOT NULL DEFAULT 0,
    youtube_link VARCHAR(500),
    stock_alert_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    click_count INTEGER NOT NULL DEFAULT 0,
    product_category_id BIGINT,
    product_brand_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_product_category
        FOREIGN KEY (product_category_id) REFERENCES product_category (id),
    CONSTRAINT fk_product_brand
        FOREIGN KEY (product_brand_id) REFERENCES product_brand (id)
);

CREATE INDEX idx_product_category_id ON product (product_category_id);
CREATE INDEX idx_product_brand_id ON product (product_brand_id);
