<?php
require_once "config.php";
require_once "includes/auth_check.php";

$message = "";
$message_type = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name        = trim($_POST['name']);
    $phone       = trim($_POST['phone']);
    $gender      = $_POST['gender'];
    $responsible = $_POST['responsible_for'];
    $camp_no     = $_POST['camp_no'];

    $stmt = $conn->prepare(
        "INSERT INTO Volunteer (Name, Phone, Gender, Responsible_For, Camp_No, Status)
         VALUES (?, ?, ?, ?, ?, 'Active')"
    );
    $stmt->bind_param("sssss", $name, $phone, $gender, $responsible, $camp_no);

    if ($stmt->execute()) {
        $message = "ভলান্টিয়ার সফলভাবে যোগ করা হয়েছে!";
        $message_type = "success";
    } else {
        $message = "ত্রুটি হয়েছে: " . $stmt->error;
        $message_type = "error";
    }
    $stmt->close();
}

$active = "volunteer";
require_once "includes/header.php";

// ড্রপডাউনে দেখানোর জন্য সব ক্যাম্পের তালিকা আনা হচ্ছে
$camps = $conn->query("SELECT Camp_No, Camp_Name FROM Camp ORDER BY Camp_No");
?>

<h2 class="page-title">নতুন ভলান্টিয়ার যোগ করুন</h2>

<?php if ($message): ?>
    <div class="alert-<?php echo $message_type; ?>"><?php echo htmlspecialchars($message); ?></div>
<?php endif; ?>

<div class="form-box">
    <form method="post">
        <div class="form-group">
            <label>নাম *</label>
            <input type="text" name="name" required>
        </div>
        <div class="form-group">
            <label>ফোন নম্বর *</label>
            <input type="text" name="phone" required placeholder="01XXXXXXXXX">
        </div>
        <div class="form-group">
            <label>লিঙ্গ</label>
            <select name="gender">
                <option value="Male">পুরুষ</option>
                <option value="Female">নারী</option>
                <option value="Other">অন্যান্য</option>
            </select>
        </div>
        <div class="form-group">
            <label>দায়িত্ব (Responsible For) *</label>
            <select name="responsible_for" required>
                <option value="Food">Food</option>
                <option value="Medicine">Medicine</option>
                <option value="Cloths">Cloths</option>
                <option value="Rescue">Rescue</option>
                <option value="Logistics">Logistics</option>
                <option value="Registration">Registration</option>
                <option value="Other">Other</option>
            </select>
        </div>
        <div class="form-group">
            <label>ক্যাম্প নির্বাচন করুন</label>
            <select name="camp_no">
                <option value="">— নির্বাচন করুন —</option>
                <?php while ($c = $camps->fetch_assoc()): ?>
                    <option value="<?php echo htmlspecialchars($c['Camp_No']); ?>">
                        <?php echo htmlspecialchars($c['Camp_No'] . ' - ' . $c['Camp_Name']); ?>
                    </option>
                <?php endwhile; ?>
            </select>
        </div>
        <button type="submit" class="btn">সংরক্ষণ করুন</button>
        <a href="volunteer.php" style="margin-left:10px;">তালিকায় ফিরে যান</a>
    </form>
</div>

<?php require_once "includes/footer.php"; ?>
