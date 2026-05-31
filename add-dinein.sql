-- ============================================================
--  CoffeeDoza — Add dine-in to order_type
--  Run this in phpMyAdmin > coffeedoza > SQL tab
-- ============================================================

ALTER TABLE `orders`
  MODIFY COLUMN `order_type`
    ENUM('dine-in', 'pickup', 'delivery')
    NOT NULL DEFAULT 'dine-in';
