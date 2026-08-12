<?php
require_once "config.php";
require_once "includes/mailer.php";

$message = "";
$message_type = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email']);

    $stmt = $conn->prepare("SELECT Admin_ID, Full_Name, Email_Verified FROM Admin WHERE Email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        $message = "এই ইমেইলে কোনো অ্যাকাউন্ট পাওয়া যায়নি।";
        $message_type = "error";
    } else {
        $admin = $result->fetch_assoc();

        if ($admin['Email_Verified']) {
            $message = "এই অ্যাকাউন্ট আগে থেকেই ভেরিফাই করা আছে। সরাসরি লগইন করুন।";
            $message_type = "success";
        } else {
            // নতুন টোকেন জেনারেট করে পুরনোটা রিপ্লেস করা হচ্ছে
            $token = bin2hex(random_bytes(32));
            $expiry = date("Y-m-d H:i:s", strtotime("+1 hour"));

            $upd = $conn->prepare(
                "UPDATE Admin SET Verification_Token = ?, Token_Expiry = ? WHERE Admin_ID = ?"
            );
            $upd->bind_param("ssi", $token, $expiry, $admin['Admin_ID']);
            $upd->execute();

            if (sendVerificationEmail($email, $admin['Full_Name'], $token)) {
                $message = "নতুন ভেরিফিকেশন লিংক আপনার ইমেইলে পাঠানো হয়েছে।";
                $message_type = "success";
            } else {
                $message = "ইমেইল পাঠাতে সমস্যা হয়েছে। কিছুক্ষণ পর আবার চেষ্টা করুন।";
                $message_type = "error";
            }
        }
    }
    $stmt->close();
}
?>
<!DOCTYPE html>
<html lang="bn">
<head>
    <meta charset="UTF-8">
    <title>ভেরিফিকেশন লিংক আবার পাঠান - ReliefLinkBD</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-body">

<div class="auth-box">
    <h2 class="page-title" style="border:none; text-align:center;">🛟 ReliefLinkBD</h2>
    <p style="text-align:center; color:#666; margin-bottom:20px;">ভেরিফিকেশন লিংক আবার পাঠান</p>

    <?php if ($message): ?>
        <div class="alert-<?php echo $message_type; ?>"><?php echo htmlspecialchars($message); ?></div>
    <?php endif; ?>

    <form method="post">
        <div class="form-group">
            <label>আপনার রেজিস্ট্রেশনে দেওয়া ইমেইল</label>
            <input type="email" name="email" required>
        </div>
        <button type="submit" class="btn" style="width:100%;">লিংক পাঠান</button>
    </form>

    <p style="text-align:center; margin-top:16px; font-size:14px;">
        <a href="login.php">লগইন পেজে ফিরে যান</a>
    </p>
</div>

</body>
</html>
