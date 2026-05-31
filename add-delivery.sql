-- ============================================================
--  CoffeeDoza — Add Delivery Option
--  Run this in phpMyAdmin > coffeedoza database > SQL tab
-- ============================================================

ALTER TABLE `orders`
  ADD COLUMN `order_type`       ENUM('pickup','delivery') NOT NULL DEFAULT 'pickup' AFTER `table_number`,
  ADD COLUMN `delivery_address` VARCHAR(300) DEFAULT NULL AFTER `order_type`,
  ADD COLUMN `delivery_fee`     DECIMAL(8,2) NOT NULL DEFAULT 0.00 AFTER `delivery_address`;

-- Update the order summary view to include delivery info
CREATE OR REPLACE VIEW `v_orders_summary` AS
SELECT
  o.id,
  o.customer_name,
  o.table_number,
  o.order_type,
  o.delivery_address,
  o.delivery_fee,
  o.status,
  o.total,
  o.points_earned,
  o.created_at,
  COUNT(oi.id)        AS item_lines,
  SUM(oi.quantity)    AS total_qty,
  u.email             AS user_email
FROM `orders` o
LEFT JOIN `order_items` oi ON oi.order_id = o.id
LEFT JOIN `users`       u  ON u.id        = o.user_id
GROUP BY o.id;
