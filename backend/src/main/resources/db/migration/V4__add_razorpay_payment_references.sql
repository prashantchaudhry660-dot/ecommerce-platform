ALTER TABLE orders
    ADD COLUMN razorpay_order_id VARCHAR(100) NULL,
    ADD COLUMN razorpay_payment_id VARCHAR(100) NULL;

CREATE INDEX idx_orders_razorpay_order_id ON orders(razorpay_order_id);
