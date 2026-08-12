<?php
require_once "config.php";
require_once "includes/auth_check.php";
$active = "family";

$message = "";
$message_type = "";

// ---------- ফর্ম সাবমিট হ্যান্ডলিং ----------
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $card_no   = trim($_POST['relief_card_no']);
    $head_name = trim($_POST['head_name']);
    $mobile    = trim($_POST['mobile_no']);
    $district  = trim($_POST['district']);
    $upazila   = trim($_POST['upazila']);
    $priority  = $_POST['priority_level'];
    $damage    = $_POST['house_damage_level'];

    // Prepared Statement ব্যবহার করা হয়েছে - SQL Injection থেকে সুরক্ষার জন্য
    $stmt = $conn->prepare(
        "INSERT INTO Family (Relief_Card_No, Head_Name, Mobile_No, District, Upazila,
                              Priority_Level, House_Damage_Level, Card_Status)
         VALUES (?, ?, ?, ?, ?, ?, ?, 'Active')"
    );
    $stmt->bind_param("sssssss", $card_no, $head_name, $mobile, $district, $upazila, $priority, $damage);

    if ($stmt->execute()) {
        $message = "পরিবার সফলভাবে যোগ করা হয়েছে!";
        $message_type = "success";
    } else {
        $message = "ত্রুটি হয়েছে: " . $stmt->error;
        $message_type = "error";
    }
    $stmt->close();
}

require_once "includes/header.php";
?>

<h2 class="page-title">নতুন পরিবার যোগ করুন</h2>

<?php if ($message): ?>
    <div class="alert-<?php echo $message_type; ?>"><?php echo htmlspecialchars($message); ?></div>
<?php endif; ?>

<div class="form-box">
    <form method="post">
        <div class="form-group">
            <label>রিলিফ কার্ড নং *</label>
            <input type="text" name="relief_card_no" required placeholder="যেমন: RC-2026-0012">
        </div>
        <div class="form-group">
            <label>পরিবার প্রধানের নাম *</label>
            <input type="text" name="head_name" required>
        </div>
        <div class="form-group">
            <label>মোবাইল নম্বর</label>
            <input type="text" name="mobile_no" placeholder="01XXXXXXXXX">
        </div>
        <div class="form-group">
            <label>জেলা</label>
            <input type="text" name="district">
        </div>
        <div class="form-group">
            <label>উপজেলা</label>
            <input type="text" name="upazila">
        </div>
        <div class="form-group">
            <label>বাড়ির ক্ষতির মাত্রা</label>
            <select name="house_damage_level">
                <option value="None">নেই</option>
                <option value="Partial">আংশিক</option>
                <option value="Fully_Damaged">সম্পূর্ণ ক্ষতিগ্রস্ত</option>
            </select>
        </div>
        <div class="form-group">
            <label>প্রায়োরিটি লেভেল</label>
            <select name="priority_level">
                <option value="High">High</option>
                <option value="Medium" selected>Medium</option>
                <option value="Low">Low</option>
            </select>
        </div>
        <button type="submit" class="btn">সংরক্ষণ করুন</button>
        <a href="family.php" style="margin-left:10px;">তালিকায় ফিরে যান</a>
    </form>
</div>

<?php require_once "includes/footer.php"; ?>
