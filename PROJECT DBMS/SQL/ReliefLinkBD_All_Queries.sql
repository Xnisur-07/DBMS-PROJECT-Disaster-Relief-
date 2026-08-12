-- ================================================================
-- ReliefLinkBD - সম্পূর্ণ SQL কুইরি রেফারেন্স
-- phpMyAdmin (XAMPP) এ USE ReliefLinkBD; করে যেকোনো কুইরি রান করা যাবে
-- ================================================================

USE ReliefLinkBD;

-- ================================================================
-- SECTION 1: সাধারণ SELECT (প্রতিটা টেবিলের জন্য - ২০টি)
-- ================================================================

SELECT * FROM Disaster_Event;
SELECT * FROM Admin;
SELECT * FROM Warehouse;
SELECT * FROM Item_Category;
SELECT * FROM Camp;
SELECT * FROM Volunteer;
SELECT * FROM Vehicle;
SELECT * FROM Donor;
SELECT * FROM Family;
SELECT * FROM Family_Member;
SELECT * FROM Relief_Item;
SELECT * FROM Relief_Package;
SELECT * FROM Package_Item;
SELECT * FROM Donation_Item;
SELECT * FROM Distribution;
SELECT * FROM Distribution_Details;
SELECT * FROM Complaint;
SELECT * FROM Notification;
SELECT * FROM Fund_Allocation;
SELECT * FROM Audit_Log;

-- নির্দিষ্ট কলাম বাছাই করে দেখা (SELECT *  না করে ভালো প্র্যাকটিস)
SELECT Family_ID, Head_Name, Mobile_No, District FROM Family;
SELECT Donor_ID, Name, Donor_Type, Amount FROM Donor;
SELECT Item_ID, Item_Name, Quantity_Available, Unit FROM Relief_Item;


-- ================================================================
-- SECTION 2: WHERE ফিল্টার কুইরি
-- ================================================================

-- ২.১ উচ্চ-প্রায়োরিটি ও সক্রিয় পরিবার
SELECT Relief_Card_No, Head_Name, District, Priority_Level
FROM Family
WHERE Priority_Level = 'High' AND Card_Status = 'Active';

-- ২.২ যেসব পরিবারের বাড়ি সম্পূর্ণ ক্ষতিগ্রস্ত হয়েছে
SELECT Relief_Card_No, Head_Name, District, Upazila
FROM Family
WHERE House_Damage_Level = 'Fully_Damaged';

-- ২.৩ নির্দিষ্ট জেলার পরিবার খোঁজা
SELECT Head_Name, Mobile_No, Village
FROM Family
WHERE District = 'Sylhet';

-- ২.৪ ৫০ ইউনিটের কম স্টক আছে এমন আইটেম (Low Stock Alert)
SELECT Item_Name, Quantity_Available, Unit
FROM Relief_Item
WHERE Quantity_Available <= 50;

-- ২.৫ যেসব আইটেমের মেয়াদ ৬ মাসের মধ্যে শেষ হয়ে যাবে
SELECT Item_Name, Expiry_Date
FROM Relief_Item
WHERE Expiry_Date IS NOT NULL
  AND Expiry_Date <= DATE_ADD(CURDATE(), INTERVAL 6 MONTH);

-- ২.৬ ১ লক্ষ টাকার বেশি দান করেছেন এমন দাতা
SELECT Name, Donor_Type, Amount
FROM Donor
WHERE Donation_Type = 'Money' AND Amount > 100000;

-- ২.৭ যেসব Complaint এখনো সমাধান হয়নি
SELECT Complaint_ID, Family_ID, Complaint_Type, Description, Complaint_Date
FROM Complaint
WHERE Status = 'Open';

-- ২.৮ গর্ভবতী/স্তন্যদানকারী সদস্য
SELECT Name, Age, Family_ID
FROM Family_Member
WHERE Is_Pregnant = TRUE OR Is_Lactating = TRUE;

-- ২.৯ ১৮ বছরের নিচে শিশু সদস্যদের তালিকা
SELECT Name, Age, Family_ID
FROM Family_Member
WHERE Is_Child = TRUE OR Age < 18;

-- ২.১০ BETWEEN দিয়ে তারিখ ফিল্টার (জুন মাসের ডোনেশন)
SELECT Name, Amount, Donation_Date
FROM Donor
WHERE Donation_Date BETWEEN '2026-06-01' AND '2026-06-30';

-- ২.১১ IN() দিয়ে একাধিক ভ্যালু ফিল্টার
SELECT Head_Name, District
FROM Family
WHERE District IN ('Sylhet', 'Kurigram', 'Netrokona');

-- ২.১২ LIKE দিয়ে নাম সার্চ (partial match)
SELECT Head_Name, Mobile_No
FROM Family
WHERE Head_Name LIKE '%Karim%';

-- ২.১৩ IS NULL / IS NOT NULL চেক
SELECT Name, Transaction_Ref
FROM Donor
WHERE Transaction_Ref IS NULL;   -- ক্যাশ ডোনেশন, কোনো ট্রানজেকশন আইডি নেই


-- ================================================================
-- SECTION 3: ORDER BY, LIMIT, DISTINCT
-- ================================================================

-- ৩.১ সবচেয়ে বড় পরিবার আগে দেখানো
SELECT Head_Name, Total_Members
FROM Family
ORDER BY Total_Members DESC;

-- ৩.২ সাম্প্রতিক ৫টা ডোনেশন
SELECT Name, Amount, Donation_Date
FROM Donor
ORDER BY Donation_Date DESC
LIMIT 5;

-- ৩.৩ সব ইউনিক জেলার তালিকা
SELECT DISTINCT District FROM Family;

-- ৩.৪ সব ইউনিক Item ক্যাটাগরি নাম
SELECT DISTINCT Category_Name FROM Item_Category;


-- ================================================================
-- SECTION 4: AGGREGATE ফাংশন (COUNT, SUM, AVG, MAX, MIN) + GROUP BY
-- ================================================================

-- ৪.১ মোট কতটা পরিবার নিবন্ধিত
SELECT COUNT(*) AS Total_Families FROM Family;

-- ৪.২ জেলাভিত্তিক পরিবারের সংখ্যা
SELECT District, COUNT(*) AS Family_Count
FROM Family
GROUP BY District
ORDER BY Family_Count DESC;

-- ৪.৩ প্রায়োরিটি লেভেল অনুযায়ী পরিবারের সংখ্যা
SELECT Priority_Level, COUNT(*) AS Total
FROM Family
GROUP BY Priority_Level;

-- ৪.৪ মোট নগদ ডোনেশনের পরিমাণ
SELECT SUM(Amount) AS Total_Cash_Donation
FROM Donor
WHERE Donation_Type = 'Money';

-- ৪.৫ দাতার ধরন অনুযায়ী গড় ডোনেশন
SELECT Donor_Type, AVG(Amount) AS Average_Donation, COUNT(*) AS Donor_Count
FROM Donor
WHERE Donation_Type = 'Money'
GROUP BY Donor_Type;

-- ৪.৬ সর্বোচ্চ এবং সর্বনিম্ন ডোনেশনের পরিমাণ
SELECT MAX(Amount) AS Highest_Donation, MIN(Amount) AS Lowest_Donation
FROM Donor
WHERE Donation_Type = 'Money';

-- ৪.৭ ক্যাটাগরি অনুযায়ী মোট আইটেম সংখ্যা ও গড় দাম
SELECT ic.Category_Name, COUNT(ri.Item_ID) AS Item_Count, AVG(ri.Unit_Price) AS Avg_Price
FROM Relief_Item ri
JOIN Item_Category ic ON ri.Category_ID = ic.Category_ID
GROUP BY ic.Category_Name;

-- ৪.৮ ক্যাম্পভিত্তিক মোট বিতরণকৃত প্যাকেজ সংখ্যা
SELECT Camp_No, SUM(Quantity_Packages) AS Total_Packages, COUNT(*) AS Total_Distributions
FROM Distribution
WHERE Status = 'Completed'
GROUP BY Camp_No;

-- ৪.৯ ভলান্টিয়ার প্রতি কতগুলো বিতরণ হয়েছে (HAVING দিয়ে ফিল্টার)
SELECT Volunteer_ID, COUNT(*) AS Total_Handled
FROM Distribution
GROUP BY Volunteer_ID
HAVING COUNT(*) >= 1
ORDER BY Total_Handled DESC;

-- ৪.১০ প্রতিটা দুর্যোগ ইভেন্টে কতগুলো পরিবার প্রভাবিত হয়েছে
SELECT de.Event_Name, COUNT(f.Family_ID) AS Affected_Families
FROM Disaster_Event de
LEFT JOIN Family f ON de.Event_ID = f.Event_ID
GROUP BY de.Event_Name
ORDER BY Affected_Families DESC;

-- ৪.১১ গুদামভিত্তিক মোট মজুদের আর্থিক মূল্য
SELECT w.Warehouse_Name, SUM(ri.Quantity_Available * ri.Unit_Price) AS Total_Stock_Value
FROM Relief_Item ri
JOIN Warehouse w ON ri.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_Name
ORDER BY Total_Stock_Value DESC;


-- ================================================================
-- SECTION 5: JOIN কুইরি (একাধিক টেবিল একসাথে)
-- ================================================================

-- ৫.১ পরিবার + তার সদস্যদের তালিকা (INNER JOIN)
SELECT f.Head_Name, fm.Name AS Member_Name, fm.Relation_To_Head, fm.Age
FROM Family f
JOIN Family_Member fm ON f.Family_ID = fm.Family_ID
ORDER BY f.Head_Name;

-- ৫.২ বিতরণের সম্পূর্ণ বিবরণ (৪টা টেবিল JOIN)
SELECT d.Distribution_ID, f.Head_Name, rp.Package_Name, v.Name AS Volunteer, d.Distribution_Date
FROM Distribution d
JOIN Family f ON d.Family_ID = f.Family_ID
JOIN Relief_Package rp ON d.Package_ID = rp.Package_ID
JOIN Volunteer v ON d.Volunteer_ID = v.Volunteer_ID;

-- ৫.৩ কোন প্যাকেজে কোন কোন আইটেম, কী পরিমাণে আছে
SELECT rp.Package_Name, ri.Item_Name, pi.Quantity_Per_Package, ri.Unit
FROM Package_Item pi
JOIN Relief_Package rp ON pi.Package_ID = rp.Package_ID
JOIN Relief_Item ri ON pi.Item_ID = ri.Item_ID
ORDER BY rp.Package_Name;

-- ৫.৪ কোন দাতা কোন আইটেম দান করেছেন
SELECT dn.Name AS Donor_Name, ri.Item_Name, di.Quantity_Donated, di.Unit, di.Donation_Date
FROM Donation_Item di
JOIN Donor dn ON di.Donor_ID = dn.Donor_ID
JOIN Relief_Item ri ON di.Item_ID = ri.Item_ID;

-- ৫.৫ কোন পরিবার কোন ক্যাম্পে আছে এবং সেই ক্যাম্পের ইনচার্জ কে
SELECT f.Head_Name, f.Shelter_Center, c.Camp_Name, c.In_Charge_Name, c.Contact_No
FROM Family f
JOIN Camp c ON f.Shelter_Center = c.Camp_No;

-- ৫.৬ LEFT JOIN - সব পরিবার দেখাও, এমনকি যাদের কোনো Complaint নেই তাদেরও
SELECT f.Head_Name, cm.Complaint_Type, cm.Status
FROM Family f
LEFT JOIN Complaint cm ON f.Family_ID = cm.Family_ID;

-- ৫.৭ কোন Admin কোন Complaint সমাধান করেছেন
SELECT cm.Complaint_ID, cm.Complaint_Type, a.Full_Name AS Resolved_By_Admin, cm.Resolved_Date
FROM Complaint cm
JOIN Admin a ON cm.Resolved_By = a.Admin_ID
WHERE cm.Status = 'Resolved';

-- ৫.৮ Distribution_Details থেকে দেখা - কোন পরিবারকে ঠিক কী কী আইটেম, কত পরিমাণে দেওয়া হয়েছে
SELECT f.Head_Name, ri.Item_Name, dd.Quantity_Given, ri.Unit, d.Distribution_Date
FROM Distribution_Details dd
JOIN Distribution d ON dd.Distribution_ID = d.Distribution_ID
JOIN Family f ON d.Family_ID = f.Family_ID
JOIN Relief_Item ri ON dd.Item_ID = ri.Item_ID
ORDER BY d.Distribution_Date DESC;

-- ৫.৯ কোন ভেহিকল কোন গুদাম থেকে কোন বিতরণে ব্যবহৃত হয়েছে
SELECT ve.Vehicle_No, ve.Vehicle_Type, w.Warehouse_Name, d.Distribution_Date, f.Head_Name
FROM Distribution d
JOIN Vehicle ve ON d.Vehicle_ID = ve.Vehicle_ID
JOIN Warehouse w ON ve.Warehouse_ID = w.Warehouse_ID
JOIN Family f ON d.Family_ID = f.Family_ID;

-- ৫.১০ ফান্ড বরাদ্দ বনাম খরচ - ইভেন্ট অনুযায়ী
SELECT de.Event_Name, fa.Allocated_Amount, fa.Spent_Amount, fa.Remaining_Amount
FROM Fund_Allocation fa
JOIN Disaster_Event de ON fa.Event_ID = de.Event_ID
ORDER BY fa.Remaining_Amount ASC;


-- ================================================================
-- SECTION 6: SUBQUERY (নেস্টেড কুইরি)
-- ================================================================

-- ৬.১ গড় ডোনেশনের চেয়ে বেশি দিয়েছেন এমন দাতা
SELECT Name, Amount
FROM Donor
WHERE Donation_Type = 'Money'
AND Amount > (SELECT AVG(Amount) FROM Donor WHERE Donation_Type = 'Money');

-- ৬.২ যেসব পরিবার এখনো কোনো বিতরণ পায়নি
SELECT Head_Name, Relief_Card_No
FROM Family
WHERE Family_ID NOT IN (SELECT DISTINCT Family_ID FROM Distribution);

-- ৬.৩ সবচেয়ে বেশি ডোনেশনকারী দাতার নাম বের করা
SELECT Name, Amount
FROM Donor
WHERE Amount = (SELECT MAX(Amount) FROM Donor);

-- ৬.৪ যেসব Relief_Item কোনো প্যাকেজে ব্যবহৃত হয়নি
SELECT Item_Name
FROM Relief_Item
WHERE Item_ID NOT IN (SELECT DISTINCT Item_ID FROM Package_Item);

-- ৬.৫ প্রতিটা Family-এর সদস্য সংখ্যা সাব-কুইরি দিয়ে যাচাই (Total_Members কলামের সাথে মিলিয়ে দেখা)
SELECT Family_ID, Head_Name, Total_Members,
       (SELECT COUNT(*) FROM Family_Member fm WHERE fm.Family_ID = f.Family_ID) AS Actual_Count
FROM Family f;


-- ================================================================
-- SECTION 7: ভিউ (VIEW) থেকে ডেটা আনা
-- ================================================================

SELECT * FROM View_High_Priority_Families;
SELECT * FROM View_Stock_Summary;
SELECT * FROM View_Stock_Summary WHERE Stock_Status = 'Critical - Low Stock';
SELECT * FROM View_Donor_Summary ORDER BY Total_Cash_Donated DESC;
SELECT * FROM View_Camp_Distribution_Summary;
SELECT * FROM View_Volunteer_Workload;
SELECT * FROM View_Special_Needs_Members;


-- ================================================================
-- SECTION 8: INSERT কুইরি (নতুন ডেটা যোগ করা - প্রতিটা মূল টেবিলের উদাহরণ)
-- ================================================================

INSERT INTO Disaster_Event (Event_Name, Event_Type, Affected_District, Start_Date, Severity_Level, Status)
VALUES ('বন্যা - গাইবান্ধা', 'Flood', 'Gaibandha', '2026-07-14', 'High', 'Ongoing');

INSERT INTO Warehouse (Warehouse_Name, District, Upazila, Address, Capacity, In_Charge_Name, Contact_No, Status)
VALUES ('গাইবান্ধা গুদাম', 'Gaibandha', 'Gaibandha Sadar', 'Station Road, Gaibandha', 2000, 'Sohrab Hossain', '01922233344', 'Active');

INSERT INTO Family (Relief_Card_No, Head_Name, Mobile_No, District, Upazila, Priority_Level, House_Damage_Level, Card_Status)
VALUES ('RC-2026-0012', 'Alamin Sheikh', '01311000012', 'Gaibandha', 'Gaibandha Sadar', 'High', 'Fully_Damaged', 'Active');

INSERT INTO Family_Member (Family_ID, Name, Gender, Age, Relation_To_Head, Is_Child)
VALUES (LAST_INSERT_ID(), 'Alamin Sheikh', 'Male', 40, 'Self', FALSE);

INSERT INTO Donor (Name, Donor_Type, Phone, Send_Via, Donation_Type, Amount, Purpose)
VALUES ('Nasir Uddin', 'Individual', '01911100011', 'Bkash', 'Money', 25000.00, 'Flood Relief - Gaibandha');

INSERT INTO Volunteer (Name, Phone, Gender, Responsible_For, Camp_No, Status)
VALUES ('Rumana Islam', '01611000011', 'Female', 'Food', 'CMP-001', 'Active');

INSERT INTO Complaint (Family_ID, Complaint_Type, Description, Status)
VALUES (1, 'Other', 'ক্যাম্পে পর্যাপ্ত পানি নেই', 'Open');

INSERT INTO Notification (Family_ID, Message, Channel, Status)
VALUES (1, 'আপনার আবেদন যাচাই করা হচ্ছে।', 'SMS', 'Pending');


-- ================================================================
-- SECTION 9: UPDATE কুইরি (বিদ্যমান ডেটা পরিবর্তন)
-- ================================================================

-- ৯.১ একটা পরিবারের প্রায়োরিটি লেভেল পরিবর্তন
UPDATE Family
SET Priority_Level = 'High'
WHERE Family_ID = 7;

-- ৯.২ কোনো Complaint সমাধান হিসেবে চিহ্নিত করা
UPDATE Complaint
SET Status = 'Resolved', Resolved_By = 1, Resolved_Date = CURDATE()
WHERE Complaint_ID = 3;

-- ৯.৩ একটা ভলান্টিয়ারকে নিষ্ক্রিয় করা
UPDATE Volunteer
SET Status = 'Inactive'
WHERE Volunteer_ID = 7;

-- ৯.৪ Relief_Item এর দাম সংশোধন করা
UPDATE Relief_Item
SET Unit_Price = 58.00
WHERE Item_Name = 'চাল (মোটা)';

-- ৯.৫ একটা Vehicle কে মেইনটেন্যান্সে পাঠানো
UPDATE Vehicle
SET Status = 'Under_Maintenance'
WHERE Vehicle_No = 'SYL-METRO-TRK-002';

-- ৯.৬ একসাথে একাধিক পরিবারের কার্ড ব্লক করা (শর্তসাপেক্ষে)
UPDATE Family
SET Card_Status = 'Blocked'
WHERE Card_Status = 'Inactive' AND House_Damage_Level = 'None';


-- ================================================================
-- SECTION 10: DELETE কুইরি (সতর্কতার সাথে ব্যবহার করবেন)
-- ================================================================

-- ১০.১ একটা নির্দিষ্ট Notification মুছে ফেলা
DELETE FROM Notification
WHERE Notification_ID = 5;

-- ১০.২ কোনো Family_Member ডিলিট করা (Trigger অটো Total_Members কমিয়ে দেবে)
DELETE FROM Family_Member
WHERE Member_ID = 14;

-- ১০.৩ Rejected হওয়া পুরনো Complaint মুছে ফেলা
DELETE FROM Complaint
WHERE Status = 'Rejected';

-- সতর্কতা: নিচের মতো WHERE ছাড়া DELETE কখনো করবেন না - পুরো টেবিল খালি হয়ে যাবে!
-- DELETE FROM Family;   -- ❌ ভুল, এটা রান করবেন না


-- ================================================================
-- SECTION 11: প্রজেক্টের জন্য কিছু গুরুত্বপূর্ণ রিপোর্ট কুইরি
-- ================================================================

-- ১১.১ সবচেয়ে বেশি সাহায্য প্রয়োজন এমন ৫টা পরিবার (multi-factor priority)
SELECT Head_Name, District, Total_Members, House_Damage_Level, Priority_Level
FROM Family
WHERE Card_Status = 'Active'
ORDER BY
    FIELD(Priority_Level, 'High', 'Medium', 'Low'),
    FIELD(House_Damage_Level, 'Fully_Damaged', 'Partial', 'None'),
    Total_Members DESC
LIMIT 5;

-- ১১.২ কোন ক্যাম্পে ভলান্টিয়ার সবচেয়ে কম আছে (রিসোর্স গ্যাপ বের করা)
SELECT c.Camp_No, c.Camp_Name, COUNT(v.Volunteer_ID) AS Volunteer_Count
FROM Camp c
LEFT JOIN Volunteer v ON c.Camp_No = v.Camp_No AND v.Status = 'Active'
GROUP BY c.Camp_No, c.Camp_Name
ORDER BY Volunteer_Count ASC;

-- ১১.৩ মোট কত টাকা দান এসেছে বনাম মোট কত টাকা খরচ হয়েছে (সামগ্রিক আর্থিক অবস্থা)
SELECT
    (SELECT SUM(Amount) FROM Donor WHERE Donation_Type = 'Money') AS Total_Donated,
    (SELECT SUM(Spent_Amount) FROM Fund_Allocation) AS Total_Spent,
    (SELECT SUM(Amount) FROM Donor WHERE Donation_Type = 'Money')
      - (SELECT SUM(Spent_Amount) FROM Fund_Allocation) AS Net_Balance;

-- ১১.৪ প্রতিটা প্যাকেজের সম্পূর্ণ খরচ, সবচেয়ে খরুচে প্যাকেজ আগে
SELECT Package_Name, Package_Type, Total_Cost
FROM Relief_Package
ORDER BY Total_Cost DESC;

-- ১১.৫ কোন মাসে সবচেয়ে বেশি ডোনেশন এসেছে (MONTH ফাংশন ব্যবহার করে)
SELECT MONTHNAME(Donation_Date) AS Month, SUM(Amount) AS Total
FROM Donor
WHERE Donation_Type = 'Money'
GROUP BY MONTH(Donation_Date), MONTHNAME(Donation_Date)
ORDER BY MONTH(Donation_Date);

-- ১১.৬ Audit_Log থেকে সাম্প্রতিক পরিবর্তনগুলো দেখা
SELECT Table_Name, Record_ID, Action_Type, Changed_By, Change_Date
FROM Audit_Log
ORDER BY Change_Date DESC
LIMIT 20;

-- ================================================================
-- END OF QUERY REFERENCE
-- ================================================================
--VIEWS PART--
-- 1. High Priority Families
SELECT * FROM View_High_Priority_Families;


-- 2. Stock Summary
SELECT * FROM View_Stock_Summary;


-- 3. Donor Summary
SELECT * FROM View_Donor_Summary;


-- 4. Camp Distribution Summary
SELECT * FROM View_Camp_Distribution_Summary;


-- 5. Volunteer Workload
SELECT * FROM View_Volunteer_Workload;


-- 6. Special Needs Members
SELECT * FROM View_Special_Needs_Members;

--TRIGGER SQL--
-- ============================================
-- TRIGGER TEST QUERIES
-- ============================================

-- 1. Test: Donation Item Insert
-- Stock should INCREASE after donation
SELECT Item_ID, Item_Name, Quantity_Available
FROM Relief_Item
WHERE Item_ID = 1;

INSERT INTO Donation_Item
(Donor_ID, Item_ID, Quantity_Donated)
VALUES (1, 1, 20);

SELECT Item_ID, Item_Name, Quantity_Available
FROM Relief_Item
WHERE Item_ID = 1;


-- 2. Test: Block Distribution if Stock is Insufficient
-- This should show an error message
SELECT Item_ID, Item_Name, Quantity_Available
FROM Relief_Item
WHERE Item_ID = 1;

INSERT INTO Distribution_Details
(Item_ID, Quantity_Given)
VALUES (1, 999999);


-- 3. Test: Distribution Insert
-- Stock should DECREASE after distribution
SELECT Item_ID, Item_Name, Quantity_Available
FROM Relief_Item
WHERE Item_ID = 1;

INSERT INTO Distribution_Details
(Item_ID, Quantity_Given)
VALUES (1, 5);

SELECT Item_ID, Item_Name, Quantity_Available
FROM Relief_Item
WHERE Item_ID = 1;


-- 4. Test: Family Member Insert
-- Total_Members should automatically INCREASE
SELECT Family_ID, Total_Members
FROM Family
WHERE Family_ID = 1;

INSERT INTO Family_Member
(Family_ID, Name, Age)
VALUES (1, 'Test Member', 25);

SELECT Family_ID, Total_Members
FROM Family
WHERE Family_ID = 1;


-- 5. Test: Family Member Delete
-- Total_Members should automatically DECREASE
SELECT *
FROM Family_Member
WHERE Family_ID = 1;

DELETE FROM Family_Member
WHERE Member_ID = 1;

SELECT Family_ID, Total_Members
FROM Family
WHERE Family_ID = 1;


-- 6. Test: Package Item Insert
-- Total_Cost should automatically RECALCULATE
SELECT Package_ID, Total_Cost
FROM Relief_Package
WHERE Package_ID = 1;

INSERT INTO Package_Item
(Package_ID, Item_ID, Quantity_Per_Package)
VALUES (1, 1, 2);

SELECT Package_ID, Total_Cost
FROM Relief_Package
WHERE Package_ID = 1;


-- 7. Test: Package Item Delete
-- Total_Cost should automatically RECALCULATE
DELETE FROM Package_Item
WHERE Package_ID = 1
AND Item_ID = 1;

SELECT Package_ID, Total_Cost
FROM Relief_Package
WHERE Package_ID = 1;


-- 8. Test: Family Audit Log
-- Updating Family should create an Audit_Log record
SELECT *
FROM Audit_Log
WHERE Table_Name = 'Family';

UPDATE Family
SET Priority_Level = 'High'
WHERE Family_ID = 1;

SELECT *
FROM Audit_Log
WHERE Table_Name = 'Family'
ORDER BY Record_ID;


-- 9. Check All Triggers
SHOW TRIGGERS;

--PROCEDURE--
CALL GetFamilyDetails(1);
-- ============================================
-- PROCEDURE 2: Get Low Stock Items
-- ============================================


-- Run:
CALL GetLowStockItems();


-- ============================================
-- PROCEDURE 3: Get Camp Distribution Summary
-- ============================================

-- Run:
CALL GetCampSummary(1);


-- ============================================
-- PROCEDURE 4: Get Special Needs Members
-- ============================================

-- Run:
CALL GetSpecialNeedsMembers();