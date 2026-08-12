<?php
// ============================================================
// includes/auth_check.php
// যেকোনো প্রোটেক্টেড পেজের শুরুতে এটা require_once করলেই
// লগইন করা না থাকলে স্বয়ংক্রিয়ভাবে login.php তে পাঠিয়ে দেবে।
//
// ব্যবহার (রোল-ভিত্তিক সুরক্ষার জন্য, ঐচ্ছিক):
//   $allowed_roles = ['Super_Admin', 'Staff'];
//   require_once "includes/auth_check.php";
// এভাবে $allowed_roles সেট করে দিলে শুধু ওই রোলগুলোই পেজ দেখতে পারবে,
// $allowed_roles সেট না করলে যেকোনো লগইন করা ইউজারই দেখতে পারবে।
// ============================================================

if (!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

// যদি পেজে নির্দিষ্ট রোল দরকার হয়, সেটা চেক করা হচ্ছে
if (isset($allowed_roles) && !in_array($_SESSION['role'], $allowed_roles)) {
    header("Location: index.php?error=access_denied");
    exit;
}
?>
