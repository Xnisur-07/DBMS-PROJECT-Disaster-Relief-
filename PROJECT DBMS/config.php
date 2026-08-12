<?php
// ============================================================
// config.php - ডেটাবেজ কানেকশন + সেশন শুরু করার ফাইল
// এই ফাইলটা প্রতিটা পেজে সবার আগে require_once দিয়ে যুক্ত করতে হবে
// ============================================================

// লগইন সেশন ট্র্যাক করার জন্য - সব পেজে একবারই শুরু হবে
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$db_host = "localhost";   // XAMPP এ সাধারণত localhost
$db_user = "root";        // XAMPP এর ডিফল্ট ইউজার
$db_pass = "";            // XAMPP এ ডিফল্ট পাসওয়ার্ড ফাঁকা থাকে
$db_name = "relieflinkbd"; // আপনার ডাটাবেজের নাম

$conn = new mysqli($db_host, $db_user, $db_pass, $db_name);

if ($conn->connect_error) {
    die("ডেটাবেজ কানেকশন ব্যর্থ হয়েছে: " . $conn->connect_error);
}

// বাংলা/ইউনিকোড ডেটা সঠিকভাবে দেখানোর জন্য
$conn->set_charset("utf8mb4");
?>
