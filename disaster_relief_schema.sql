-- ---------------- 16. Distribution_Details (needs Distribution, Relief_Item) ----------------
CREATE TABLE Distribution_Details (
    Detail_ID INT AUTO_INCREMENT PRIMARY KEY,
    Distribution_ID INT NOT NULL,
    Item_ID INT NOT NULL,
    Quantity_Given DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_distdetails_distribution
        FOREIGN KEY (Distribution_ID) REFERENCES Distribution(Distribution_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_distdetails_item
        FOREIGN KEY (Item_ID) REFERENCES Relief_Item(Item_ID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_qty_given CHECK (Quantity_Given > 0)
);
-- ---------------- 17. Complaint (needs Family, Admin) ----------------
CREATE TABLE Complaint (
    Complaint_ID INT AUTO_INCREMENT PRIMARY KEY,
    Family_ID INT NOT NULL,
    Complaint_Type ENUM('Item_Not_Received','Wrong_Quantity','Volunteer_Behavior','Card_Issue','Other') NOT NULL,
    Description VARCHAR(500),
    Complaint_Date DATE DEFAULT (CURRENT_DATE),
    Status ENUM('Open','In_Progress','Resolved','Rejected') DEFAULT 'Open',
    Resolved_By INT,
    Resolved_Date DATE,
    CONSTRAINT fk_complaint_family
        FOREIGN KEY (Family_ID) REFERENCES Family(Family_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_complaint_admin
        FOREIGN KEY (Resolved_By) REFERENCES Admin(Admin_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);
-- ---------------- 18. Notification (needs Family) ----------------
CREATE TABLE Notification (
    Notification_ID INT AUTO_INCREMENT PRIMARY KEY,
    Family_ID INT NOT NULL,
    Message VARCHAR(300) NOT NULL,
    Channel ENUM('SMS','Call','Email') DEFAULT 'SMS',
    Sent_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status ENUM('Sent','Failed','Pending') DEFAULT 'Pending',
    CONSTRAINT fk_notification_family
        FOREIGN KEY (Family_ID) REFERENCES Family(Family_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
-- ---------------- 19. Fund_Allocation (needs Disaster_Event) ----------------
CREATE TABLE Fund_Allocation (
    Fund_ID INT AUTO_INCREMENT PRIMARY KEY,
    Event_ID INT NOT NULL,
    Allocated_Amount DECIMAL(14,2) NOT NULL DEFAULT 0,
    Spent_Amount DECIMAL(14,2) NOT NULL DEFAULT 0,
    Source VARCHAR(150),
    Allocation_Date DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT fk_fund_event
        FOREIGN KEY (Event_ID) REFERENCES Disaster_Event(Event_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_fund_amounts CHECK (Spent_Amount <= Allocated_Amount)
);
ALTER TABLE Fund_Allocation
ADD COLUMN Remaining_Amount DECIMAL(14,2)
    GENERATED ALWAYS AS (Allocated_Amount - Spent_Amount) STORED;
-- ---------------- 20. Audit_Log (generic log, no FK) ----------------
CREATE TABLE Audit_Log (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Table_Name VARCHAR(50) NOT NULL,
    Record_ID INT NOT NULL,
    Action_Type ENUM('INSERT','UPDATE','DELETE') NOT NULL,
    Changed_By VARCHAR(100),
    Change_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Old_Value VARCHAR(500),
    New_Value VARCHAR(500)
);
