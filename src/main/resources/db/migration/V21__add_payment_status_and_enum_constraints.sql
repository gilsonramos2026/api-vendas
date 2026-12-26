ALTER TABLE online_store_order
    ADD COLUMN payment_status VARCHAR(30) NOT NULL DEFAULT 'PENDING';

ALTER TABLE online_store_order
    ADD CONSTRAINT chk_online_store_order_payment_status
        CHECK (payment_status IN ('PENDING', 'APPROVED', 'DECLINED', 'REFUNDED', 'CANCELLED'));

ALTER TABLE tracking_status
    ADD CONSTRAINT chk_tracking_status_status
        CHECK (status IN (
            'ORDER_PLACED',
            'PAYMENT_CONFIRMED',
            'PREPARING_SHIPMENT',
            'SHIPPED',
            'IN_TRANSIT',
            'OUT_FOR_DELIVERY',
            'DELIVERED',
            'DELIVERY_FAILED',
            'RETURNED',
            'CANCELLED'
        ));

ALTER TABLE sales_invoice
    ADD CONSTRAINT chk_sales_invoice_type
        CHECK (type IN ('INBOUND', 'OUTBOUND'));
