-- ================================================================
-- SECTION 4: SAMPLE / TEST DATA (10+ rows per table)
-- ================================================================

-- ---------------- Disaster_Event ----------------
INSERT INTO Disaster_Event (Event_Name, Event_Type, Affected_District, Start_Date, End_Date, Severity_Level, Status) VALUES
('বন্যা ২০২৬ - সিলেট', 'Flood', 'Sylhet', '2026-06-01', NULL, 'Critical', 'Ongoing'),
('বন্যা ২০২৬ - কুড়িগ্রাম', 'Flood', 'Kurigram', '2026-06-03', NULL, 'High', 'Ongoing'),
('ঘূর্ণিঝড় রেমাল', 'Cyclone', 'Patuakhali', '2026-05-20', '2026-05-25', 'Critical', 'Resolved'),
('অগ্নিকাণ্ড - মিরপুর বস্তি', 'Fire', 'Dhaka', '2026-04-10', '2026-04-10', 'Medium', 'Resolved'),
('ভূমিধস - রাঙামাটি', 'Landslide', 'Rangamati', '2026-06-15', NULL, 'High', 'Ongoing'),
('বন্যা ২০২৬ - নেত্রকোনা', 'Flood', 'Netrokona', '2026-06-05', NULL, 'Medium', 'Ongoing'),
('ঘূর্ণিঝড় - বরগুনা', 'Cyclone', 'Barguna', '2026-05-18', '2026-05-22', 'High', 'Resolved'),
('খরা - রাজশাহী', 'Drought', 'Rajshahi', '2026-03-01', NULL, 'Low', 'Ongoing'),
('বন্যা - জামালপুর', 'Flood', 'Jamalpur', '2026-06-08', NULL, 'High', 'Ongoing'),
('ভূমিকম্প - চট্টগ্রাম', 'Earthquake', 'Chattogram', '2026-02-14', '2026-02-14', 'Medium', 'Resolved');

-- ---------------- Admin ----------------
INSERT INTO Admin (Username, Password_Hash, Full_Name, Role, Email, Phone, Last_Login, Status) VALUES
('admin_rakib', 'e10adc3949ba59abbe56e057f20f883e', 'Rakibul Islam', 'Super_Admin', 'rakib@relieflinkbd.org', '01711111111', '2026-07-10 09:00:00', 'Active'),
('staff_shila', '25d55ad283aa400af464c76d713c07ad', 'Shila Akter', 'Staff', 'shila@relieflinkbd.org', '01722222222', '2026-07-11 10:15:00', 'Active'),
('camp_kamal', '7c6a180b36896a0a8c02787eeafb0e4c', 'Kamal Hossain', 'Camp_Manager', 'kamal@relieflinkbd.org', '01733333333', '2026-07-09 08:30:00', 'Active'),
('staff_nusrat', 'd8578edf8458ce06fbc5bb76a58c5ca4', 'Nusrat Jahan', 'Staff', 'nusrat@relieflinkbd.org', '01744444444', '2026-07-08 14:20:00', 'Active'),
('admin_farid', '5f4dcc3b5aa765d61d8327deb882cf99', 'Farid Uddin', 'Super_Admin', 'farid@relieflinkbd.org', '01755555555', '2026-07-11 07:45:00', 'Active'),
('camp_shirin', '098f6bcd4621d373cade4e832627b4f6', 'Shirin Sultana', 'Camp_Manager', 'shirin@relieflinkbd.org', '01766666666', '2026-07-10 16:00:00', 'Active'),
('staff_arif', '827ccb0eea8a706c4c34a16891f84e7b', 'Arif Hasan', 'Staff', 'arif@relieflinkbd.org', '01777777777', '2026-07-07 11:10:00', 'Active'),
('staff_tania', 'e99a18c428cb38d5f260853678922e03', 'Tania Rahman', 'Staff', 'tania@relieflinkbd.org', '01788888888', '2026-07-06 09:50:00', 'Active'),
('camp_jashim', '25f9e794323b453885f5181f1b624d0b', 'Jashim Uddin', 'Camp_Manager', 'jashim@relieflinkbd.org', '01799999999', '2026-07-05 13:40:00', 'Active'),
('admin_mitu', '670b14728ad9902aecba32e22fa4f6bd', 'Mitu Chowdhury', 'Staff', 'mitu@relieflinkbd.org', '01611111111', '2026-07-11 12:05:00', 'Disabled');

-- ---------------- Warehouse ----------------
INSERT INTO Warehouse (Warehouse_Name, District, Upazila, Address, Capacity, In_Charge_Name, Contact_No, Status) VALUES
('সিলেট কেন্দ্রীয় গুদাম', 'Sylhet', 'Sylhet Sadar', 'Bondor Bazar, Sylhet', 5000, 'Rafiqul Islam', '01811111111', 'Active'),
('কুড়িগ্রাম গুদাম', 'Kurigram', 'Kurigram Sadar', 'College Road, Kurigram', 3000, 'Anwar Hossain', '01822222222', 'Active'),
('পটুয়াখালী গুদাম', 'Patuakhali', 'Patuakhali Sadar', 'Sadar Road, Patuakhali', 4000, 'Selim Reza', '01833333333', 'Active'),
('ঢাকা কেন্দ্রীয় গুদাম', 'Dhaka', 'Mirpur', 'Mirpur-1, Dhaka', 8000, 'Delwar Hossain', '01844444444', 'Active'),
('রাঙামাটি গুদাম', 'Rangamati', 'Rangamati Sadar', 'Tabalchari, Rangamati', 2000, 'Biplob Chakma', '01855555555', 'Active'),
('নেত্রকোনা গুদাম', 'Netrokona', 'Netrokona Sadar', 'Moktarpara, Netrokona', 2500, 'Jamal Uddin', '01866666666', 'Active'),
('বরগুনা গুদাম', 'Barguna', 'Barguna Sadar', 'Town Hall Road, Barguna', 2200, 'Nazmul Haque', '01877777777', 'Active'),
('রাজশাহী গুদাম', 'Rajshahi', 'Rajshahi Sadar', 'Shaheb Bazar, Rajshahi', 3500, 'Mahbub Alam', '01888888888', 'Active'),
('জামালপুর গুদাম', 'Jamalpur', 'Jamalpur Sadar', 'Naya Bazar, Jamalpur', 2800, 'Shafiqul Islam', '01899999999', 'Active'),
('চট্টগ্রাম গুদাম', 'Chattogram', 'Panchlaish', 'GEC Circle, Chattogram', 6000, 'Ismail Hossain', '01911111111', 'Closed');

-- ---------------- Item_Category ----------------
INSERT INTO Item_Category (Category_Name, Description) VALUES
('Food', 'চাল, ডাল, তেল, লবণ ইত্যাদি খাদ্যসামগ্রী'),
('Medicine', 'জরুরি ওষুধ ও প্রাথমিক চিকিৎসা সামগ্রী'),
('Cloths', 'কম্বল, শাড়ি, লুঙ্গি, শিশুদের পোশাক'),
('Water', 'বিশুদ্ধ পানি ও পানি বিশুদ্ধকরণ সামগ্রী'),
('Hygiene', 'সাবান, স্যানিটাইজার, স্যানিটারি ন্যাপকিন'),
('Shelter', 'তাঁবু, ত্রিপল, দড়ি'),
('Baby_Care', 'শিশুখাদ্য, ডায়াপার'),
('Cooking', 'চুলা, হাঁড়ি-পাতিল, জ্বালানি কাঠ'),
('Education', 'খাতা, কলম, বই (শিশুদের জন্য)'),
('Others', 'অন্যান্য প্রয়োজনীয় সামগ্রী');

-- ---------------- Camp ----------------
INSERT INTO Camp (Camp_No, Camp_Name, Location, Capacity, In_Charge_Name, Contact_No, Status, Event_ID) VALUES
('CMP-001', 'সিলেট সদর আশ্রয়কেন্দ্র', 'Sylhet Government Primary School', 500, 'Kamal Hossain', '01733333333', 'Active', 1),
('CMP-002', 'কুড়িগ্রাম উচ্চ বিদ্যালয় ক্যাম্প', 'Kurigram High School', 400, 'Shirin Sultana', '01766666666', 'Active', 2),
('CMP-003', 'পটুয়াখালী কলেজ ক্যাম্প', 'Patuakhali Govt College', 350, 'Jashim Uddin', '01799999999', 'Closed', 3),
('CMP-004', 'মিরপুর কমিউনিটি সেন্টার', 'Mirpur Community Hall', 200, 'Delwar Hossain', '01844444444', 'Closed', 4),
('CMP-005', 'রাঙামাটি স্কুল ক্যাম্প', 'Rangamati Model School', 300, 'Biplob Chakma', '01855555555', 'Active', 5),
('CMP-006', 'নেত্রকোনা মাদ্রাসা ক্যাম্প', 'Netrokona Madrasha', 250, 'Jamal Uddin', '01866666666', 'Active', 6),
('CMP-007', 'বরগুনা ইউনিয়ন পরিষদ ক্যাম্প', 'Barguna Union Parishad', 220, 'Nazmul Haque', '01877777777', 'Closed', 7),
('CMP-008', 'সিলেট দ্বিতীয় ক্যাম্প', 'Sylhet Eidgah Ground', 450, 'Kamal Hossain', '01733333333', 'Active', 1),
('CMP-009', 'জামালপুর স্কুল ক্যাম্প', 'Jamalpur Govt Primary School', 280, 'Shafiqul Islam', '01899999999', 'Active', 9),
('CMP-010', 'কুড়িগ্রাম দ্বিতীয় ক্যাম্প', 'Kurigram Union Complex', 300, 'Shirin Sultana', '01766666666', 'Active', 2);

-- ---------------- Volunteer ----------------
INSERT INTO Volunteer (Name, Phone, NID, Gender, Address, Responsible_For, Camp_No, Join_Date, Status) VALUES
('Sohel Rana', '01611000001', '1990100000001', 'Male', 'Sylhet Sadar', 'Food', 'CMP-001', '2026-06-02', 'Active'),
('Rina Akter', '01611000002', '1992100000002', 'Female', 'Kurigram Sadar', 'Medicine', 'CMP-002', '2026-06-04', 'Active'),
('Jahid Hasan', '01611000003', '1988100000003', 'Male', 'Patuakhali Sadar', 'Cloths', 'CMP-003', '2026-05-21', 'Inactive'),
('Farzana Yasmin', '01611000004', '1995100000004', 'Female', 'Mirpur, Dhaka', 'Food', 'CMP-004', '2026-04-11', 'Inactive'),
('Milton Chakma', '01611000005', '1991100000005', 'Male', 'Rangamati Sadar', 'Rescue', 'CMP-005', '2026-06-16', 'Active'),
('Sumaiya Islam', '01611000006', '1993100000006', 'Female', 'Netrokona Sadar', 'Medicine', 'CMP-006', '2026-06-06', 'Active'),
('Nayeem Khan', '01611000007', '1989100000007', 'Male', 'Barguna Sadar', 'Logistics', 'CMP-007', '2026-05-19', 'Inactive'),
('Popy Rani', '01611000008', '1994100000008', 'Female', 'Sylhet Sadar', 'Registration', 'CMP-008', '2026-06-03', 'Active'),
('Rasel Ahmed', '01611000009', '1990100000009', 'Male', 'Jamalpur Sadar', 'Food', 'CMP-009', '2026-06-09', 'Active'),
('Shanta Begum', '01611000010', '1996100000010', 'Female', 'Kurigram Sadar', 'Cloths', 'CMP-010', '2026-06-05', 'Active');

-- ---------------- Vehicle ----------------
INSERT INTO Vehicle (Vehicle_No, Vehicle_Type, Driver_Name, Driver_Phone, Warehouse_ID, Capacity_KG, Status) VALUES
('DHK-METRO-TRK-001', 'Truck', 'Abul Kalam', '01511000001', 4, 5000, 'Available'),
('SYL-METRO-TRK-002', 'Truck', 'Shamsul Haque', '01511000002', 1, 4500, 'On_Trip'),
('KUR-VAN-003', 'Van', 'Habib Mia', '01511000003', 2, 1500, 'Available'),
('PTK-BOAT-004', 'Boat', 'Rustom Ali', '01511000004', 3, 800, 'Available'),
('DHK-PICKUP-005', 'Pickup', 'Selim Miah', '01511000005', 4, 1200, 'Under_Maintenance'),
('RGM-BOAT-006', 'Boat', 'Bikash Chakma', '01511000006', 5, 700, 'Available'),
('NTK-VAN-007', 'Van', 'Korim Sheikh', '01511000007', 6, 1600, 'Available'),
('BRG-TRK-008', 'Truck', 'Aziz Molla', '01511000008', 7, 3000, 'On_Trip'),
('RAJ-VAN-009', 'Van', 'Mizanur Rahman', '01511000009', 8, 1400, 'Available'),
('JML-TRK-010', 'Truck', 'Yusuf Ali', '01511000010', 9, 3500, 'Available');

-- ---------------- Donor ----------------
INSERT INTO Donor (Name, Donor_Type, Phone, Email, Address, Send_Via, Donation_Type, Amount, Donation_Date, Purpose, Transaction_Ref) VALUES
('Md. Aminul Islam', 'Individual', '01911100001', 'aminul@gmail.com', 'Gulshan, Dhaka', 'Bkash', 'Money', 50000.00, '2026-06-05', 'Flood Relief - Sylhet', 'TXN-BK-0001'),
('Bangladesh Red Crescent', 'NGO', '01911100002', 'contact@brcs.org', 'Moghbazar, Dhaka', 'Bank_Transfer', 'Money', 500000.00, '2026-06-06', 'Emergency Fund', 'TXN-BNK-0002'),
('Shahana Parvin', 'Individual', '01911100003', 'shahana@gmail.com', 'Dhanmondi, Dhaka', 'Nagad', 'Money', 15000.00, '2026-06-07', 'Cyclone Relief', 'TXN-NG-0003'),
('BRAC', 'NGO', '01911100004', 'info@brac.net', 'Mohakhali, Dhaka', 'Bank_Transfer', 'Item', 0.00, '2026-06-08', 'Food Package Donation', 'TXN-BNK-0004'),
('Grameenphone Ltd.', 'Organization', '01911100005', 'csr@grameenphone.com', 'Bashundhara, Dhaka', 'Cheque', 'Money', 1000000.00, '2026-06-01', 'Flood Relief Fund', 'TXN-CHQ-0005'),
('Rahim Traders', 'Organization', '01911100006', 'rahim.traders@gmail.com', 'Chattogram', 'Cash', 'Item', 0.00, '2026-06-10', 'Rice Donation', NULL),
('Overseas Bangladeshi Assoc.', 'Foreign', '01911100007', 'oba.uk@gmail.com', 'London, UK', 'Bank_Transfer', 'Money', 2000000.00, '2026-06-02', 'Flood Relief - General', 'TXN-BNK-0007'),
('Ministry of Disaster Management', 'Government', '01911100008', 'info@modmr.gov.bd', 'Secretariat, Dhaka', 'Bank_Transfer', 'Money', 5000000.00, '2026-06-03', 'National Disaster Fund', 'TXN-BNK-0008'),
('Farhana Chowdhury', 'Individual', '01911100009', 'farhana@gmail.com', 'Uttara, Dhaka', 'Rocket', 'Money', 8000.00, '2026-06-11', 'Medicine Donation', 'TXN-RK-0009'),
('Square Pharmaceuticals', 'Organization', '01911100010', 'csr@squarepharma.com', 'Kawran Bazar, Dhaka', 'In_Kind', 'Item', 0.00, '2026-06-09', 'Medicine Donation', NULL);

-- ---------------- Family ----------------
INSERT INTO Family (Relief_Card_No, QR_Code, Head_Name, Head_NID, Mobile_No, District, Upazila, Union_Name, Village, Shelter_Center, House_Damage_Level, Priority_Level, Card_Status, Event_ID) VALUES
('RC-2026-0001', 'QR0001SYL', 'Abdul Karim', '19851234567', '01311000001', 'Sylhet', 'Sylhet Sadar', 'Khadimnagar', 'Tultikor', 'CMP-001', 'Fully_Damaged', 'High', 'Active', 1),
('RC-2026-0002', 'QR0002SYL', 'Momtaz Begum', '19871234568', '01311000002', 'Sylhet', 'Sylhet Sadar', 'Khadimnagar', 'Modina Market', 'CMP-001', 'Partial', 'Medium', 'Active', 1),
('RC-2026-0003', 'QR0003KUR', 'Shahid Mia', '19801234569', '01311000003', 'Kurigram', 'Kurigram Sadar', 'Holokhana', 'Char Bhurungamari', 'CMP-002', 'Fully_Damaged', 'High', 'Active', 2),
('RC-2026-0004', 'QR0004PTK', 'Rahima Khatun', '19751234570', '01311000004', 'Patuakhali', 'Patuakhali Sadar', 'Lohalia', 'Lohalia Bazar', 'CMP-003', 'Partial', 'Medium', 'Active', 3),
('RC-2026-0005', 'QR0005DHK', 'Nurul Amin', '19901234571', '01311000005', 'Dhaka', 'Mirpur', 'Ward 7', 'Bou Bazar Bosti', 'CMP-004', 'Fully_Damaged', 'High', 'Inactive', 4),
('RC-2026-0006', 'QR0006RGM', 'Bina Chakma', '19881234572', '01311000006', 'Rangamati', 'Rangamati Sadar', 'Balukhali', 'Tabalchari', 'CMP-005', 'Fully_Damaged', 'High', 'Active', 5),
('RC-2026-0007', 'QR0007NTK', 'Jasim Uddin', '19831234573', '01311000007', 'Netrokona', 'Netrokona Sadar', 'Moudam', 'Moktarpara', 'CMP-006', 'Partial', 'Low', 'Active', 6),
('RC-2026-0008', 'QR0008BRG', 'Salma Begum', '19791234574', '01311000008', 'Barguna', 'Barguna Sadar', 'Gulishakhali', 'Ainna Bazar', 'CMP-007', 'Partial', 'Medium', 'Active', 7),
('RC-2026-0009', 'QR0009SYL', 'Fazlul Haque', '19861234575', '01311000009', 'Sylhet', 'Sylhet Sadar', 'Khadimpara', 'Airport Road', 'CMP-008', 'Fully_Damaged', 'High', 'Active', 1),
('RC-2026-0010', 'QR0010JML', 'Rokeya Sultana', '19821234576', '01311000010', 'Jamalpur', 'Jamalpur Sadar', 'Rashidpur', 'Naya Bazar', 'CMP-009', 'Partial', 'Medium', 'Active', 9),
('RC-2026-0011', 'QR0011KUR', 'Habibur Rahman', '19841234577', '01311000011', 'Kurigram', 'Kurigram Sadar', 'Holokhana', 'Union Complex', 'CMP-010', 'None', 'Low', 'Active', 2);

-- ---------------- Family_Member ----------------
INSERT INTO Family_Member (Family_ID, Name, Gender, Age, Date_Of_Birth, Relation_To_Head, Is_Child, Is_Pregnant, Is_Lactating, Is_Disabled, Blood_Group, Chronic_Disease, Special_Needs) VALUES
(1, 'Abdul Karim', 'Male', 45, '1981-03-10', 'Self', FALSE, FALSE, FALSE, FALSE, 'B+', NULL, NULL),
(1, 'Rahela Karim', 'Female', 38, '1988-05-14', 'Wife', FALSE, TRUE, FALSE, FALSE, 'O+', NULL, 'Pregnancy - 7 months, needs regular checkup'),
(1, 'Rakib Karim', 'Male', 10, '2016-01-20', 'Son', TRUE, FALSE, FALSE, FALSE, 'B+', NULL, NULL),
(2, 'Momtaz Begum', 'Female', 50, '1976-02-01', 'Self', FALSE, FALSE, FALSE, TRUE, 'A+', 'Diabetes', 'Wheelchair needed'),
(2, 'Sabbir Ahmed', 'Male', 20, '2006-07-15', 'Son', FALSE, FALSE, FALSE, FALSE, 'A+', NULL, NULL),
(3, 'Shahid Mia', 'Male', 40, '1986-06-25', 'Self', FALSE, FALSE, FALSE, FALSE, 'O-', NULL, NULL),
(3, 'Nasima Akter', 'Female', 35, '1991-08-30', 'Wife', FALSE, FALSE, TRUE, FALSE, 'AB+', NULL, 'Lactating mother - needs nutrition support'),
(3, 'Rafi Mia', 'Male', 3, '2023-04-01', 'Son', TRUE, FALSE, FALSE, FALSE, 'O-', NULL, NULL),
(4, 'Rahima Khatun', 'Female', 60, '1966-01-01', 'Self', FALSE, FALSE, FALSE, FALSE, 'B-', 'Hypertension', NULL),
(4, 'Karim Sheikh', 'Male', 65, '1961-01-01', 'Husband', FALSE, FALSE, FALSE, TRUE, 'B-', 'Heart Disease', 'Requires regular medicine'),
(5, 'Nurul Amin', 'Male', 30, '1996-09-09', 'Self', FALSE, FALSE, FALSE, FALSE, 'A-', NULL, NULL),
(6, 'Bina Chakma', 'Female', 42, '1984-03-03', 'Self', FALSE, FALSE, FALSE, FALSE, 'O+', NULL, NULL),
(6, 'Sujon Chakma', 'Male', 8, '2018-11-11', 'Son', TRUE, FALSE, FALSE, FALSE, 'O+', NULL, NULL),
(9, 'Fazlul Haque', 'Male', 55, '1971-04-04', 'Self', FALSE, FALSE, FALSE, FALSE, 'AB-', 'Asthma', NULL);

-- ---------------- Relief_Item ----------------
INSERT INTO Relief_Item (Item_Name, Category_ID, Warehouse_ID, Unit, Quantity_Available, Unit_Price, Expiry_Date, Received_Date) VALUES
('চাল (মোটা)', 1, 1, 'KG', 2000.00, 55.00, '2027-01-01', '2026-06-02'),
('মসুর ডাল', 1, 1, 'KG', 800.00, 110.00, '2027-01-01', '2026-06-02'),
('সয়াবিন তেল', 1, 2, 'Liter', 500.00, 175.00, '2027-06-01', '2026-06-04'),
('খাবার স্যালাইন (ORS)', 2, 1, 'Packet', 3000.00, 6.00, '2027-12-01', '2026-06-03'),
('প্যারাসিটামল', 2, 4, 'Packet', 1500.00, 15.00, '2028-01-01', '2026-06-05'),
('কম্বল', 3, 3, 'Piece', 600.00, 350.00, NULL, '2026-05-20'),
('বিশুদ্ধ পানির বোতল', 4, 3, 'Liter', 4000.00, 20.00, '2026-12-01', '2026-05-21'),
('স্যানিটারি ন্যাপকিন', 5, 2, 'Packet', 700.00, 45.00, '2027-03-01', '2026-06-06'),
('ত্রিপল (শেল্টার)', 6, 5, 'Piece', 300.00, 500.00, NULL, '2026-06-16'),
('বেবি ফর্মুলা', 7, 4, 'Packet', 400.00, 320.00, '2027-02-01', '2026-06-08'),
('লবণ', 1, 6, 'KG', 900.00, 35.00, '2028-01-01', '2026-06-06'),
('হাত ধোয়ার সাবান', 5, 4, 'Piece', 1000.00, 25.00, '2027-05-01', '2026-06-08');

-- ---------------- Relief_Package ----------------
INSERT INTO Relief_Package (Package_Name, Package_Type, Description, Created_Date, Status) VALUES
('Standard Food Package', 'Food', 'চাল, ডাল, তেল, লবণ সমন্বিত পরিবার প্রতি সাধারণ খাদ্য প্যাকেজ', '2026-06-02', 'Active'),
('Emergency Medical Kit', 'Medicine', 'ORS, প্যারাসিটামল সহ জরুরি চিকিৎসা কিট', '2026-06-03', 'Active'),
('Winter Support Package', 'Cloths', 'কম্বল ও শীতবস্ত্র সমন্বিত প্যাকেজ', '2026-06-04', 'Active'),
('Family Mixed Package', 'Mixed', 'খাদ্য, পানি এবং হাইজিন সামগ্রীর সমন্বিত প্যাকেজ', '2026-06-05', 'Active'),
('Infant Care Package', 'Other', 'বেবি ফর্মুলা ও শিশু সামগ্রী সমন্বিত প্যাকেজ', '2026-06-06', 'Active'),
('Shelter Support Package', 'Other', 'ত্রিপল ও শেল্টার নির্মাণ সামগ্রী', '2026-06-16', 'Active'),
('Hygiene Kit', 'Other', 'সাবান, স্যানিটারি ন্যাপকিন সমন্বিত কিট', '2026-06-07', 'Active'),
('Cyclone Relief Package', 'Mixed', 'ঘূর্ণিঝড় দুর্গতদের জন্য বিশেষ প্যাকেজ', '2026-05-22', 'Discontinued'),
('Elderly Care Package', 'Medicine', 'বয়স্কদের জন্য বিশেষ ওষুধ ও খাদ্য প্যাকেজ', '2026-06-09', 'Active'),
('Small Family Package', 'Food', 'ছোট পরিবারের জন্য অর্ধেক পরিমাণ খাদ্য প্যাকেজ', '2026-06-10', 'Active');

-- ---------------- Package_Item ----------------
INSERT INTO Package_Item (Package_ID, Item_ID, Quantity_Per_Package) VALUES
(1, 1, 10.00), (1, 2, 3.00), (1, 3, 2.00), (1, 11, 1.00),
(2, 4, 5.00), (2, 5, 2.00),
(3, 6, 2.00),
(4, 1, 5.00), (4, 7, 6.00), (4, 12, 2.00),
(5, 10, 3.00),
(6, 9, 1.00),
(7, 8, 2.00), (7, 12, 3.00),
(9, 5, 3.00), (9, 4, 2.00),
(10, 1, 5.00), (10, 2, 1.00);

-- ---------------- Donation_Item ----------------
INSERT INTO Donation_Item (Donor_ID, Item_ID, Quantity_Donated, Unit, Donation_Date, Warehouse_ID, Remarks) VALUES
(4, 1, 500.00, 'KG', '2026-06-08', 1, 'BRAC food donation - rice'),
(4, 2, 200.00, 'KG', '2026-06-08', 1, 'BRAC food donation - lentil'),
(6, 1, 300.00, 'KG', '2026-06-10', 6, 'Rahim Traders rice donation'),
(10, 5, 1000.00, 'Packet', '2026-06-09', 4, 'Square Pharma paracetamol donation'),
(10, 4, 2000.00, 'Packet', '2026-06-09', 1, 'Square Pharma ORS donation'),
(2, 3, 100.00, 'Liter', '2026-06-06', 2, 'Red Crescent oil donation'),
(2, 6, 150.00, 'Piece', '2026-06-06', 3, 'Red Crescent blanket donation'),
(8, 7, 1000.00, 'Liter', '2026-06-03', 3, 'Govt water bottle supply'),
(8, 9, 100.00, 'Piece', '2026-06-16', 5, 'Govt tarpaulin supply'),
(5, 11, 200.00, 'KG', '2026-06-06', 6, 'Grameenphone CSR salt donation');

-- ---------------- Distribution ----------------
INSERT INTO Distribution (Family_ID, Package_ID, Volunteer_ID, Camp_No, Distribution_Date, Distribution_Time, Quantity_Packages, Status, Remarks, Vehicle_ID) VALUES
(1, 1, 1, 'CMP-001', '2026-06-10', '09:30:00', 1, 'Completed', 'Delivered on time', 2),
(2, 2, 1, 'CMP-001', '2026-06-10', '10:00:00', 1, 'Completed', 'Elderly disabled member present', 2),
(3, 1, 2, 'CMP-002', '2026-06-11', '11:15:00', 2, 'Completed', 'Large family - double package', 3),
(4, 4, 3, 'CMP-003', '2026-05-23', '14:00:00', 1, 'Completed', NULL, 4),
(5, 3, 4, 'CMP-004', '2026-04-12', '15:30:00', 1, 'Completed', 'Fire victim family', NULL),
(6, 6, 5, 'CMP-005', '2026-06-17', '09:00:00', 1, 'Completed', 'Landslide affected', 6),
(7, 1, 6, 'CMP-006', '2026-06-07', '10:45:00', 1, 'Pending', 'Awaiting confirmation', 7),
(8, 8, 7, 'CMP-007', '2026-05-24', '13:20:00', 1, 'Completed', 'Cyclone relief package', 8),
(9, 5, 8, 'CMP-008', '2026-06-12', '16:00:00', 1, 'Completed', 'Pregnant mother priority', 2),
(10, 1, 9, 'CMP-009', '2026-06-11', '12:00:00', 1, 'Completed', NULL, 10),
(11, 10, 10, 'CMP-010', '2026-06-13', '10:30:00', 1, 'Cancelled', 'Family relocated before distribution', 3);

-- ---------------- Distribution_Details ----------------
INSERT INTO Distribution_Details (Distribution_ID, Item_ID, Quantity_Given) VALUES
(1, 1, 10.00), (1, 2, 3.00), (1, 3, 2.00),
(2, 4, 5.00), (2, 5, 2.00),
(3, 1, 20.00), (3, 2, 6.00),
(4, 1, 5.00), (4, 7, 6.00),
(5, 6, 2.00),
(6, 9, 1.00),
(7, 1, 10.00),
(8, 8, 2.00),
(9, 10, 3.00),
(10, 1, 5.00);

-- ---------------- Complaint ----------------
INSERT INTO Complaint (Family_ID, Complaint_Type, Description, Complaint_Date, Status, Resolved_By, Resolved_Date) VALUES
(1, 'Item_Not_Received', 'কম্বল বরাদ্দ থাকলেও এখনো পাইনি', '2026-06-11', 'Resolved', 1, '2026-06-12'),
(2, 'Wrong_Quantity', 'ডাল কম দেওয়া হয়েছে বলে অভিযোগ', '2026-06-11', 'In_Progress', 2, NULL),
(3, 'Volunteer_Behavior', 'ভলান্টিয়ারের আচরণ নিয়ে অসন্তুষ্টি', '2026-06-12', 'Open', NULL, NULL),
(4, 'Card_Issue', 'রিলিফ কার্ডে ভুল নাম ছাপা হয়েছে', '2026-05-24', 'Resolved', 5, '2026-05-26'),
(5, 'Item_Not_Received', 'পানি সরবরাহ পাওয়া যায়নি', '2026-04-13', 'Rejected', 2, '2026-04-14'),
(6, 'Other', 'ক্যাম্পে বিদ্যুৎ সংযোগ নেই', '2026-06-18', 'Open', NULL, NULL),
(7, 'Wrong_Quantity', 'চাল কম দেওয়া হয়েছে', '2026-06-08', 'Open', NULL, NULL),
(8, 'Card_Issue', 'মোবাইল নম্বর ভুল আপডেট হয়েছে', '2026-05-25', 'Resolved', 5, '2026-05-27'),
(9, 'Volunteer_Behavior', 'সময়মতো বিতরণ হয়নি', '2026-06-13', 'In_Progress', 1, NULL),
(10, 'Item_Not_Received', 'ওষুধ প্যাকেজ পাওয়া যায়নি', '2026-06-12', 'Open', NULL, NULL);

-- ---------------- Notification ----------------
INSERT INTO Notification (Family_ID, Message, Channel, Sent_Date, Status) VALUES
(1, 'আপনার ত্রাণ প্যাকেজ প্রস্তুত, ১০ জুন CMP-001 থেকে সংগ্রহ করুন।', 'SMS', '2026-06-09 08:00:00', 'Sent'),
(2, 'আপনার মেডিকেল কিট প্রস্তুত হয়েছে।', 'SMS', '2026-06-09 08:05:00', 'Sent'),
(3, 'CMP-002 ক্যাম্পে আগামীকাল ত্রাণ বিতরণ হবে।', 'SMS', '2026-06-10 09:00:00', 'Sent'),
(4, 'আপনার রিলিফ কার্ড আপডেট হয়েছে।', 'Call', '2026-05-26 10:00:00', 'Sent'),
(5, 'ত্রাণ বিতরণ সম্পন্ন হয়েছে, ধন্যবাদ।', 'SMS', '2026-04-12 16:00:00', 'Failed'),
(6, 'শেল্টার প্যাকেজ CMP-005 এ পৌঁছেছে।', 'SMS', '2026-06-17 09:30:00', 'Sent'),
(7, 'আপনার আবেদন পর্যালোচনাধীন আছে।', 'SMS', '2026-06-07 11:00:00', 'Pending'),
(8, 'সাইক্লোন রিলিফ প্যাকেজ বিতরণ সম্পন্ন।', 'SMS', '2026-05-24 14:00:00', 'Sent'),
(9, 'গর্ভবতী মায়েদের জন্য বিশেষ প্যাকেজ প্রস্তুত।', 'Call', '2026-06-12 15:30:00', 'Sent'),
(10, 'আপনার অভিযোগ গৃহীত হয়েছে, শীঘ্রই সমাধান করা হবে।', 'SMS', '2026-06-12 17:00:00', 'Sent');

-- ---------------- Fund_Allocation ----------------
INSERT INTO Fund_Allocation (Event_ID, Allocated_Amount, Spent_Amount, Source, Allocation_Date) VALUES
(1, 2000000.00, 850000.00, 'Government Fund', '2026-06-02'),
(2, 1200000.00, 400000.00, 'Donor Pool', '2026-06-04'),
(3, 1500000.00, 1500000.00, 'Government Fund', '2026-05-21'),
(4, 300000.00, 300000.00, 'Local NGO Fund', '2026-04-11'),
(5, 700000.00, 200000.00, 'Donor Pool', '2026-06-16'),
(6, 500000.00, 150000.00, 'Government Fund', '2026-06-06'),
(7, 600000.00, 600000.00, 'Foreign Aid', '2026-05-19'),
(8, 250000.00, 50000.00, 'Donor Pool', '2026-03-02'),
(9, 800000.00, 300000.00, 'Government Fund', '2026-06-09'),
(10, 400000.00, 400000.00, 'Local NGO Fund', '2026-02-15');

-- ================================================================
-- END OF MASTER FILE
-- ================================================================