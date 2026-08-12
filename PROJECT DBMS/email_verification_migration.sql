-- ================================================================
-- email_verification_migration.sql
-- Admin টেবিলে ইমেইল ভেরিফিকেশনের জন্য ৩টা নতুন কলাম যোগ করা হচ্ছে
-- phpMyAdmin এর SQL ট্যাবে গিয়ে এটা একবার রান করুন
-- ================================================================

USE ReliefLinkBD;

ALTER TABLE Admin
    ADD COLUMN Email_Verified BOOLEAN NOT NULL DEFAULT FALSE AFTER Status,
    ADD COLUMN Verification_Token VARCHAR(64) NULL AFTER Email_Verified,
    ADD COLUMN Token_Expiry DATETIME NULL AFTER Verification_Token;

-- ব্যাখ্যা:
-- Email_Verified      -> ইমেইল ভেরিফাই করা হয়েছে কিনা (FALSE = এখনো না)
-- Verification_Token  -> র‍্যান্ডম টোকেন যা ইমেইলের লিংকে পাঠানো হবে
-- Token_Expiry        -> টোকেনের মেয়াদ (এই সময় পার হলে টোকেন অচল হয়ে যাবে)
