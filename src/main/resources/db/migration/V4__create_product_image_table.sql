CREATE TABLE product_image (
    id BIGSERIAL PRIMARY KEY,
    original_image TEXT NOT NULL,
    thumbnail_image TEXT,
    product_id BIGINT NOT NULL,

    CONSTRAINT fk_product_image_product
        FOREIGN KEY (product_id) REFERENCES product (id) ON DELETE CASCADE
);

CREATE INDEX idx_product_image_product_id ON product_image (product_id);
