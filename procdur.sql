--CREATE PROCEDURE--
DELIMITER //
--1 Family information--
CREATE PROCEDURE GetFamilyDetails(IN p_Family_ID INT)
BEGIN
    SELECT 
        Family_ID,
        Relief_Card_No,
        Head_Name,
        Mobile_No,
        District,
        Upazila,
        Village,
        Total_Members,
        House_Damage_Level,
        Priority_Level,
        Card_Status
    FROM Family
    WHERE Family_ID = p_Family_ID;
END //

DELIMITER ;

-- ============================================
-- PROCEDURE 2: Get Low Stock Items
-- ============================================

DELIMITER //

CREATE PROCEDURE GetLowStockItems()
BEGIN
    SELECT Item_ID, Item_Name, Quantity_Available, Expiry_Date
    FROM Relief_Item
    WHERE Quantity_Available <= 50;
END //

DELIMITER ;




-- ============================================
-- PROCEDURE 3: Get Camp Distribution Summary
-- ============================================

DELIMITER //

CREATE PROCEDURE GetCampSummary(IN p_Camp_No INT)
BEGIN
    SELECT *
    FROM View_Camp_Distribution_Summary
    WHERE Camp_No = p_Camp_No;
END //

DELIMITER ;


-- ============================================
-- PROCEDURE 4: Get Special Needs Members
-- ============================================

DELIMITER //

CREATE PROCEDURE GetSpecialNeedsMembers()
BEGIN
    SELECT *
    FROM View_Special_Needs_Members;
END //

DELIMITER ;