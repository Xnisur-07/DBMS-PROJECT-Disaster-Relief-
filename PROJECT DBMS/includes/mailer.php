<?php
// ============================================================
// includes/mailer.php
// Gmail SMTP দিয়ে ইমেইল পাঠানোর জন্য কনফিগারেশন + হেল্পার ফাংশন
// ============================================================

require_once __DIR__ . "/PHPMailer/Exception.php";
require_once __DIR__ . "/PHPMailer/PHPMailer.php";
require_once __DIR__ . "/PHPMailer/SMTP.php";

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

// ---------------- SMTP সেটিংস (এখানে আপনার তথ্য বসাবেন) ----------------
// নিচে ধাপ ৩-এ বিস্তারিত বলা আছে কীভাবে এই তথ্য পাবেন।
define('SMTP_HOST', 'smtp.gmail.com');
define('SMTP_USERNAME', 'mdanisurrahman1344@gmail.com');   // <-- আপনার Gmail address
define('SMTP_PASSWORD', 'pltu kyxv souc irho');    // <-- 16-digit App Password (সাধারণ পাসওয়ার্ড না!)
define('SMTP_PORT', 587);
define('SMTP_FROM_NAME', 'relieflinkbd');

// প্রজেক্ট যেখানে চলছে তার বেস URL - verification লিংক বানানোর জন্য দরকার
define('APP_BASE_URL', 'https://wolf-daycare-heroics.ngrok-free.dev/relieflinkbd_web_v3');


/**
 * ভেরিফিকেশন ইমেইল পাঠানোর ফাংশন
 *
 * @param string $to_email    যাকে পাঠানো হবে
 * @param string $to_name     প্রাপকের নাম
 * @param string $token       ভেরিফিকেশন টোকেন
 * @return bool               সফল হলে true, ব্যর্থ হলে false
 */
function sendVerificationEmail($to_email, $to_name, $token) {
    $mail = new PHPMailer(true);

    try {
        // ---- SMTP সার্ভার সেটআপ ----
        $mail->isSMTP();
        $mail->Host       = SMTP_HOST;
        $mail->SMTPAuth   = true;
        $mail->Username   = SMTP_USERNAME;
        $mail->Password   = SMTP_PASSWORD;
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port       = SMTP_PORT;
        $mail->CharSet    = 'UTF-8';

        // ---- প্রেরক ও প্রাপক ----
        $mail->setFrom(SMTP_USERNAME, SMTP_FROM_NAME);
        $mail->addAddress($to_email, $to_name);

        // ---- মেইলের বিষয়বস্তু ----
        $verify_link = APP_BASE_URL . "/verify_email.php?token=" . urlencode($token);

        $mail->isHTML(true);
        $mail->Subject = "ReliefLinkBD - আপনার ইমেইল ভেরিফাই করুন";
        $mail->Body = "
            <div style='font-family:Arial, sans-serif; padding:20px;'>
                <h2 style='color:#1D9E75;'>ReliefLinkBD</h2>
                <p>প্রিয় " . htmlspecialchars($to_name) . ",</p>
                <p>আপনার অ্যাকাউন্ট রেজিস্ট্রেশন সম্পন্ন করতে নিচের বাটনে ক্লিক করুন:</p>
                <p style='margin:24px 0;'>
                    <a href='" . $verify_link . "'
                       style='background:#1D9E75; color:#fff; padding:12px 24px;
                              text-decoration:none; border-radius:6px; display:inline-block;'>
                       ইমেইল ভেরিফাই করুন
                    </a>
                </p>
                <p>এই লিংকটি ১ ঘণ্টার জন্য কার্যকর থাকবে।</p>
                <p style='color:#888; font-size:12px;'>
                    যদি বাটনে ক্লিক না হয়, এই লিংকটি ব্রাউজারে পেস্ট করুন:<br>
                    " . $verify_link . "
                </p>
            </div>
        ";
        $mail->AltBody = "আপনার অ্যাকাউন্ট ভেরিফাই করতে এই লিংকে যান: " . $verify_link;

        $mail->send();
        return true;

    } catch (Exception $e) {
        // ডেভেলপমেন্টের সময় এরর দেখার জন্য - প্রোডাকশনে এটা লগ ফাইলে রাখা উচিত
        error_log("Mailer Error: " . $mail->ErrorInfo);
        return false;
    }
}
?>
