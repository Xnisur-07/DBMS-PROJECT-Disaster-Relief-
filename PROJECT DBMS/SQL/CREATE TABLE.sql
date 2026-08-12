-- ================================================================
-- ReliefLinkBD - Disaster Relief & Aid Distribution Management System
-- MASTER SQL FILE (Database + Tables + Triggers + Views + Sample Data)
-- DBMS: MySQL 8.0+
-- Run this file top to bottom in one go.
-- ================================================================

DROP DATABASE IF EXISTS ReliefLinkBD;
CREATE DATABASE ReliefLinkBD;
USE ReliefLinkBD;

-- ================================================================
-- SECTION 1: TABLE CREATION (in Foreign Key dependency order)
-- ================================================================

-- ---------------- 1. Disaster_Event ----------------
CREATE TABLE Disaster_Event (
    Event_ID          INT AUTO_INCREMENT PRIMARY KEY,
    Event_Name        VARCHAR(150) NOT NULL,
    Event_Type        ENUM('Flood','Cyclone','Fire','Earthquake','Landslide','Drought','Other') NOT NULL,
    Affected_District VARCHAR(50),
    Start_Date        DATE NOT NULL,
    End_Date          DATE,
    Severity_Level    ENUM('Low','Medium','High','Critical') DEFAULT 'Medium',
    Status            ENUM('Ongoing','Resolved') DEFAULT 'Ongoing',
    CONSTRAINT chk_event_dates CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);

-- ---------------- 2. Admin ----------------
CREATE TABLE Admin (
    Admin_ID          INT AUTO_INCREMENT PRIMARY KEY,
    Username          VARCHAR(50) NOT NULL UNIQUE,
    Password_Hash     VARCHAR(255) NOT NULL,
    Full_Name         VARCHAR(100),
    Role              ENUM('Super_Admin','Staff','Camp_Manager') DEFAULT 'Staff',
    Email             VARCHAR(100) UNIQUE,
    Phone             VARCHAR(15),
    Last_Login        DATETIME,
    Status            ENUM('Active','Disabled') DEFAULT 'Active',
    Created_Date      DATE DEFAULT (CURRENT_DATE)
);

-- ---------------- 3. Warehouse ----------------
CREATE TABLE Warehouse (
    Warehouse_ID      INT AUTO_INCREMENT PRIMARY KEY,
    Warehouse_Name    VARCHAR(100) NOT NULL,
    District          VARCHAR(50),
    Upazila           VARCHAR(50),
    Address           VARCHAR(200),
    Capacity          INT,
    In_Charge_Name    VARCHAR(100),
    Contact_No        VARCHAR(15),
    Status            ENUM('Active','Closed') DEFAULT 'Active'
);

-- ---------------- 4. Item_Category ----------------
CREATE TABLE Item_Category (
    Category_ID       INT AUTO_INCREMENT PRIMARY KEY,
    Category_Name     VARCHAR(50) NOT NULL UNIQUE,
    Description       VARCHAR(200)
);

-- ---------------- 5. Camp (needs Disaster_Event) ----------------
CREATE TABLE Camp (
    Camp_No           VARCHAR(20) PRIMARY KEY,
    Camp_Name         VARCHAR(100),
    Location          VARCHAR(150),
    Capacity          INT,
    In_Charge_Name    VARCHAR(100),
    Contact_No        VARCHAR(15),
    Status            ENUM('Active','Closed') DEFAULT 'Active',
    Event_ID          INT,
    CONSTRAINT fk_camp_event
        FOREIGN KEY (Event_ID) REFERENCES Disaster_Event(Event_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ---------------- 6. Volunteer (needs Camp) ----------------
CREATE TABLE Volunteer (
    Volunteer_ID      INT AUTO_INCREMENT PRIMARY KEY,
    Name              VARCHAR(100) NOT NULL,
    Phone             VARCHAR(15) NOT NULL UNIQUE,
    NID               VARCHAR(20) UNIQUE,
    Gender            ENUM('Male','Female','Other'),
    Address           VARCHAR(200),
    Responsible_For   ENUM('Medicine','Food','Cloths','Rescue','Logistics','Registration','Other') NOT NULL,
    Camp_No           VARCHAR(20),
    Join_Date         DATE DEFAULT (CURRENT_DATE),
    Status            ENUM('Active','Inactive') DEFAULT 'Active',
    CONSTRAINT fk_volunteer_camp
        FOREIGN KEY (Camp_No) REFERENCES Camp(Camp_No)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ---------------- 7. Vehicle (needs Warehouse) ----------------
CREATE TABLE Vehicle (
    Vehicle_ID        INT AUTO_INCREMENT PRIMARY KEY,
    Vehicle_No        VARCHAR(20) NOT NULL UNIQUE,
    Vehicle_Type      ENUM('Truck','Van','Pickup','Boat','Other') NOT NULL,
    Driver_Name       VARCHAR(100),
    Driver_Phone      VARCHAR(15),
    Warehouse_ID      INT,
    Capacity_KG       DECIMAL(10,2),
    Status            ENUM('Available','On_Trip','Under_Maintenance') DEFAULT 'Available',
    CONSTRAINT fk_vehicle_warehouse
        FOREIGN KEY (Warehouse_ID) REFERENCES Warehouse(Warehouse_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ---------------- 8. Donor ----------------
CREATE TABLE Donor (
    Donor_ID          INT AUTO_INCREMENT PRIMARY KEY,
    Name              VARCHAR(100) NOT NULL,
    Donor_Type        ENUM('Individual','Organization','Government','NGO','Foreign') DEFAULT 'Individual',
    Phone             VARCHAR(15),
    Email             VARCHAR(100),
    Address           VARCHAR(200),
    Send_Via          ENUM('Cash','Bank_Transfer','Bkash','Nagad','Rocket','Cheque','In_Kind') NOT NULL,
    Donation_Type     ENUM('Money','Item') NOT NULL DEFAULT 'Money',
    Amount            DECIMAL(12,2) DEFAULT 0.00,
    Donation_Date     DATE DEFAULT (CURRENT_DATE),
    Purpose           VARCHAR(150),
    Transaction_Ref   VARCHAR(50) UNIQUE,
    CONSTRAINT chk_amount CHECK (Amount >= 0)
);

-- ---------------- 9. Family (needs Disaster_Event) ----------------
CREATE TABLE Family (
    Family_ID           INT AUTO_INCREMENT PRIMARY KEY,
    Relief_Card_No      VARCHAR(20) NOT NULL UNIQUE,
    QR_Code             VARCHAR(100) UNIQUE,
    Head_Name           VARCHAR(100) NOT NULL,
    Head_NID            VARCHAR(20) UNIQUE,
    Mobile_No           VARCHAR(15),
    District             VARCHAR(50),
    Upazila              VARCHAR(50),
    Union_Name           VARCHAR(50),
    Village              VARCHAR(50),
    Shelter_Center       VARCHAR(100),
    Total_Members        INT DEFAULT 1,
    House_Damage_Level   ENUM('None','Partial','Fully_Damaged') DEFAULT 'None',
    Priority_Level       ENUM('High','Medium','Low') DEFAULT 'Medium',
    Card_Status          ENUM('Active','Inactive','Blocked') DEFAULT 'Active',
    Registration_Date    DATE DEFAULT (CURRENT_DATE),
    Event_ID             INT,
    CONSTRAINT chk_total_members CHECK (Total_Members >= 1),
    CONSTRAINT fk_family_event
        FOREIGN KEY (Event_ID) REFERENCES Disaster_Event(Event_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ---------------- 10. Family_Member (needs Family) ----------------
CREATE TABLE Family_Member (
    Member_ID        INT AUTO_INCREMENT PRIMARY KEY,
    Family_ID         INT NOT NULL,
    Name              VARCHAR(100) NOT NULL,
    Gender            ENUM('Male','Female','Other') NOT NULL,
    Age               INT,
    Date_Of_Birth     DATE,
    Relation_To_Head  VARCHAR(30),
    Is_Child          BOOLEAN DEFAULT FALSE,
    Is_Pregnant       BOOLEAN DEFAULT FALSE,
    Is_Lactating      BOOLEAN DEFAULT FALSE,
    Is_Disabled       BOOLEAN DEFAULT FALSE,
    Blood_Group       ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
    Chronic_Disease   VARCHAR(150),
    Special_Needs     VARCHAR(200),
    CONSTRAINT fk_family_member_family
        FOREIGN KEY (Family_ID) REFERENCES Family(Family_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_age CHECK (Age >= 0 AND Age <= 130)
);

-- ---------------- 11. Relief_Item (needs Item_Category, Warehouse) ----------------
CREATE TABLE Relief_Item (
    Item_ID           INT AUTO_INCREMENT PRIMARY KEY,
    Item_Name         VARCHAR(100) NOT NULL,
    Category_ID       INT NOT NULL,
    Warehouse_ID      INT NOT NULL,
    Unit              VARCHAR(20) NOT NULL,
    Quantity_Available DECIMAL(10,2) DEFAULT 0,
    Unit_Price        DECIMAL(10,2) DEFAULT 0.00,
    Expiry_Date       DATE,
    Received_Date     DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT fk_item_category
        FOREIGN KEY (Category_ID) REFERENCES Item_Category(Category_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_item_warehouse
        FOREIGN KEY (Warehouse_ID) REFERENCES Warehouse(Warehouse_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_quantity CHECK (Quantity_Available >= 0)
);

-- ---------------- 12. Relief_Package ----------------
CREATE TABLE Relief_Package (
    Package_ID        INT AUTO_INCREMENT PRIMARY KEY,
    Package_Name      VARCHAR(100) NOT NULL,
    Package_Type      ENUM('Food','Medicine','Cloths','Mixed','Other') DEFAULT 'Mixed',
    Description       VARCHAR(200),
    Created_Date      DATE DEFAULT (CURRENT_DATE),
    Total_Cost        DECIMAL(10,2) DEFAULT 0.00,
    Status            ENUM('Active','Discontinued') DEFAULT 'Active'
);

-- ---------------- 13. Package_Item (needs Relief_Package, Relief_Item) ----------------
CREATE TABLE Package_Item (
    Package_Item_ID   INT AUTO_INCREMENT PRIMARY KEY,
    Package_ID        INT NOT NULL,
    Item_ID           INT NOT NULL,
    Quantity_Per_Package DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_packageitem_package
        FOREIGN KEY (Package_ID) REFERENCES Relief_Package(Package_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_packageitem_item
        FOREIGN KEY (Item_ID) REFERENCES Relief_Item(Item_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_qty_per_package CHECK (Quantity_Per_Package > 0),
    CONSTRAINT uq_package_item UNIQUE (Package_ID, Item_ID)
);

-- ---------------- 14. Donation_Item (needs Donor, Relief_Item, Warehouse) ----------------
CREATE TABLE Donation_Item (
    Donation_Item_ID  INT AUTO_INCREMENT PRIMARY KEY,
    Donor_ID           INT NOT NULL,
    Item_ID            INT NOT NULL,
    Quantity_Donated   DECIMAL(10,2) NOT NULL,
    Unit               VARCHAR(20) NOT NULL,
    Donation_Date      DATE DEFAULT (CURRENT_DATE),
    Warehouse_ID       INT NOT NULL,
    Remarks            VARCHAR(200),
    CONSTRAINT fk_donationitem_donor
        FOREIGN KEY (Donor_ID) REFERENCES Donor(Donor_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_donationitem_item
        FOREIGN KEY (Item_ID) REFERENCES Relief_Item(Item_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_donationitem_warehouse
        FOREIGN KEY (Warehouse_ID) REFERENCES Warehouse(Warehouse_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_qty_donated CHECK (Quantity_Donated > 0)
);

-- ---------------- 15. Distribution (needs Family, Relief_Package, Volunteer, Camp, Vehicle) ----------------
CREATE TABLE Distribution (
    Distribution_ID   INT AUTO_INCREMENT PRIMARY KEY,
    Family_ID          INT NOT NULL,
    Package_ID         INT NOT NULL,
    Volunteer_ID       INT NOT NULL,
    Camp_No            VARCHAR(20),
    Distribution_Date  DATE DEFAULT (CURRENT_DATE),
    Distribution_Time  TIME DEFAULT (CURRENT_TIME),
    Quantity_Packages  INT DEFAULT 1,
    Status             ENUM('Pending','Completed','Cancelled') DEFAULT 'Completed',
    Remarks            VARCHAR(200),
    Vehicle_ID         INT,
    CONSTRAINT fk_distribution_family
        FOREIGN KEY (Family_ID) REFERENCES Family(Family_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_distribution_package
        FOREIGN KEY (Package_ID) REFERENCES Relief_Package(Package_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_distribution_volunteer
        FOREIGN KEY (Volunteer_ID) REFERENCES Volunteer(Volunteer_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_distribution_camp
        FOREIGN KEY (Camp_No) REFERENCES Camp(Camp_No)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_distribution_vehicle
        FOREIGN KEY (Vehicle_ID) REFERENCES Vehicle(Vehicle_ID)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_qty_packages CHECK (Quantity_Packages > 0)
);