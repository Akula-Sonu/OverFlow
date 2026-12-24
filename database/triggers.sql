
USE orderflow;

-- ==========================================
-- OrderFlow: Inventory Audit Trigger
-- ==========================================

DROP TRIGGER IF EXISTS trg_inventory_audit;

DELIMITER $$

CREATE TRIGGER trg_inventory_audit
AFTER UPDATE ON products
FOR EACH ROW
BEGIN

    IF OLD.stock <> NEW.stock THEN

        INSERT INTO inventory_audit (
            product_id,
            old_stock,
            new_stock,
            stock_change,
            change_type
        )
        VALUES (
            NEW.product_id,
            OLD.stock,
            NEW.stock,
            NEW.stock - OLD.stock,
            CASE
                WHEN NEW.stock < OLD.stock
                    THEN 'SALE'
                ELSE 'RESTOCK'
            END
        );

    END IF;

END$$

DELIMITER ;

-- Verify trigger creation
SHOW TRIGGERS LIKE 'products';

-- Inspect trigger definition
SHOW CREATE TRIGGER trg_inventory_audit;
