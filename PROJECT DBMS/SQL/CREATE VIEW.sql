-- ================================================================
-- SECTION 3: VIEWS
-- ================================================================

CREATE VIEW View_High_Priority_Families AS
SELECT f.Family_ID, f.Relief_Card_No, f.Head_Name, f.Mobile_No, f.District, f.Upazila,
       f.Total_Members, f.House_Damage_Level, f.Priority_Level, f.Card_Status
FROM Family f
WHERE f.Priority_Level = 'High' AND f.Card_Status = 'Active'
ORDER BY f.House_Damage_Level DESC, f.Total_Members DESC;

CREATE VIEW View_Stock_Summary AS
SELECT w.Warehouse_ID, w.Warehouse_Name, ic.Category_Name, ri.Item_ID, ri.Item_Name,
       ri.Unit, ri.Quantity_Available, ri.Expiry_Date,
       CASE
           WHEN ri.Quantity_Available <= 10 THEN 'Critical - Low Stock'
           WHEN ri.Quantity_Available <= 50 THEN 'Warning - Medium Stock'
           ELSE 'OK'
       END AS Stock_Status
FROM Relief_Item ri
JOIN Warehouse w ON ri.Warehouse_ID = w.Warehouse_ID
JOIN Item_Category ic ON ri.Category_ID = ic.Category_ID
ORDER BY w.Warehouse_Name, ic.Category_Name;

CREATE VIEW View_Donor_Summary AS
SELECT d.Donor_ID, d.Name, d.Donor_Type, d.Donation_Type,
       COALESCE(SUM(CASE WHEN d.Donation_Type = 'Money' THEN d.Amount ELSE 0 END), 0) AS Total_Cash_Donated,
       COUNT(DISTINCT di.Donation_Item_ID) AS Total_Item_Donations,
       d.Donation_Date
FROM Donor d
LEFT JOIN Donation_Item di ON d.Donor_ID = di.Donor_ID
GROUP BY d.Donor_ID, d.Name, d.Donor_Type, d.Donation_Type, d.Donation_Date;

CREATE VIEW View_Camp_Distribution_Summary AS
SELECT c.Camp_No, c.Camp_Name, c.Location,
       COUNT(DISTINCT dist.Family_ID) AS Total_Families_Served,
       SUM(dist.Quantity_Packages) AS Total_Packages_Distributed,
       COUNT(DISTINCT dist.Volunteer_ID) AS Volunteers_Involved
FROM Camp c
LEFT JOIN Distribution dist ON c.Camp_No = dist.Camp_No AND dist.Status = 'Completed'
GROUP BY c.Camp_No, c.Camp_Name, c.Location;

CREATE VIEW View_Volunteer_Workload AS
SELECT v.Volunteer_ID, v.Name, v.Responsible_For, v.Camp_No,
       COUNT(dist.Distribution_ID) AS Total_Distributions_Handled,
       SUM(dist.Quantity_Packages) AS Total_Packages_Handled
FROM Volunteer v
LEFT JOIN Distribution dist ON v.Volunteer_ID = dist.Volunteer_ID
GROUP BY v.Volunteer_ID, v.Name, v.Responsible_For, v.Camp_No
ORDER BY Total_Distributions_Handled DESC;

CREATE VIEW View_Special_Needs_Members AS
SELECT f.Family_ID, f.Head_Name, f.Mobile_No, f.Village, fm.Member_ID, fm.Name AS Member_Name,
       fm.Age, fm.Is_Pregnant, fm.Is_Lactating, fm.Is_Disabled, fm.Chronic_Disease, fm.Special_Needs
FROM Family_Member fm
JOIN Family f ON fm.Family_ID = f.Family_ID
WHERE fm.Is_Pregnant = TRUE OR fm.Is_Lactating = TRUE OR fm.Is_Disabled = TRUE OR fm.Chronic_Disease IS NOT NULL;