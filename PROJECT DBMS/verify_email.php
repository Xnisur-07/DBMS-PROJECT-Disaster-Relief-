<?php
require_once "config.php";

$status = "";   // success | expired | invalid
$token = $_GET['token'] ?? '';

if ($token === '') {
    $status = "invalid";
} else {
    $stmt = $conn->prepare(
        "SELECT Admin_ID, Token_Expiry, Email_Verified FROM Admin WHERE Verification_Token = ?"
    );
    $stmt->bind_param("s", $token);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        $status = "invalid";
    } else {
        $admin = $result->fetch_assoc();

        if ($admin['Email_Verified']) {
            $status = "already";
        } elseif (strtotime($admin['Token_Expiry']) < time()) {
            $status = "expired";
        } else {
            // টোকেন সঠিক এবং মেয়াদ আছে - ভেরিফাই করে দেওয়া হচ্ছে
            $upd = $conn->prepare(
                "UPDATE Admin SET Email_Verified = TRUE, Verification_Token = NULL, Token_Expiry = NULL
                 WHERE Admin_ID = ?"
            );
            $upd->bind_param("i", $admin['Admin_ID']);
            $upd->execute();
            $status = "success";
        }
    }
    $stmt->close();
}
?>
<!DOCTYPE html>
<html lang="bn">
<head>
    <meta charset="UTF-8">
    <title>ইমেইল ভেরিফিকেশন - ReliefLinkBD</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-body">

<div class="auth-box" style="text-align:center;">
    <h2 class="page-title" style="border:none;">🛟 ReliefLinkBD</h2>

    <?php if ($status === "success"): ?>
        <div class="alert-success">✅ আপনার ইমেইল সফলভাবে ভেরিফাই হয়েছে! এখন লগইন করতে পারবেন।</div>
        <a href="login.php" class="btn" style="display:inline-block; margin-top:10px;">লগইন করুন</a>

    <?php elseif ($status === "already"): ?>
        <div class="alert-success">এই অ্যাকাউন্ট আগে থেকেই ভেরিফাই করা আছে।</div>
        <a href="login.php" class="btn" style="display:inline-block; margin-top:10px;">লগইন করুন</a>

    <?php elseif ($status === "expired"): ?>
        <div class="alert-error">⏰ এই লিংকের মেয়াদ শেষ হয়ে গেছে (১ ঘণ্টা পার হয়েছে)।</div>
        <a href="resend_verification.php" class="btn" style="display:inline-block; margin-top:10px;">নতুন লিংক পাঠান</a>

    <?php else: ?>
        <div class="alert-error">❌ এই ভেরিফিকেশন লিংকটি সঠিক নয়।</div>
        <a href="register.php" class="btn" style="display:inline-block; margin-top:10px;">আবার রেজিস্ট্রেশন করুন</a>
    <?php endif; ?>
</div>

</body>
</html>
