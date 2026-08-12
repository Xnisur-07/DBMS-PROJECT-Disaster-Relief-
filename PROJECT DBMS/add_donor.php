<?php
require_once "config.php";
require_once "includes/auth_check.php";
$active = "donor";

$message = "";
$message_type = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $name        = trim($_POST['name']);
    $donor_type  = $_POST['donor_type'];
    $phone       = trim($_POST['phone']);
    $send_via    = $_POST['send_via'];
    $donation_type = $_POST['donation_type'];
    $amount      = ($donation_type === 'Money') ? floatval($_POST['amount']) : 0;
    $purpose     = trim($_POST['purpose']);

    $stmt = $conn->prepare(
        "INSERT INTO Donor (Name, Donor_Type, Phone, Send_Via, Donation_Type, Amount, Purpose)
         VALUES (?, ?, ?, ?, ?, ?, ?)"
    );
    $stmt->bind_param("sssssds", $name, $donor_type, $phone, $send_via, $donation_type, $amount, $purpose);

    if ($stmt->execute()) {
        $message = "দাতা সফলভাবে যোগ করা হয়েছে!";
        $message_type = "success";
    } else {
        $message = "ত্রুটি হয়েছে: " . $stmt->error;
        $message_type = "error";
    }
    $stmt->close();
}

require_once "includes/header.php";
?>

<h2 class="page-title">নতুন দাতা যোগ করুন</h2>

<?php if ($message): ?>
    <div class="alert-<?php echo $message_type; ?>"><?php echo htmlspecialchars($message); ?></div>
<?php endif; ?>

<div class="form-box">
    <form method="post">
        <div class="form-group">
            <label>দাতার নাম *</label>
            <input type="text" name="name" required>
        </div>
        <div class="form-group">
            <label>দাতার ধরন</label>
            <select name="donor_type">
                <option value="Individual">Individual</option>
                <option value="Organization">Organization</option>
                <option value="Government">Government</option>
                <option value="NGO">NGO</option>
                <option value="Foreign">Foreign</option>
            </select>
        </div>
        <div class="form-group">
            <label>ফোন নম্বর</label>
            <input type="text" name="phone">
        </div>
        <div class="form-group">
            <label>পাঠানোর মাধ্যম *</label>
            <select name="send_via">
                <option value="Cash">Cash</option>
                <option value="Bank_Transfer">Bank Transfer</option>
                <option value="Bkash">Bkash</option>
                <option value="Nagad">Nagad</option>
                <option value="Rocket">Rocket</option>
                <option value="Cheque">Cheque</option>
                <option value="In_Kind">In Kind (জিনিসপত্র)</option>
            </select>
        </div>
        <div class="form-group">
            <label>ডোনেশনের ধরন *</label>
            <select name="donation_type">
                <option value="Money">Money (টাকা)</option>
                <option value="Item">Item (জিনিসপত্র)</option>
            </select>
        </div>
        <div class="form-group">
            <label>পরিমাণ (টাকা হলে)</label>
            <input type="number" step="0.01" name="amount" placeholder="0.00">
        </div>
        <div class="form-group">
            <label>উদ্দেশ্য</label>
            <input type="text" name="purpose" placeholder="যেমন: Flood Relief - Sylhet">
        </div>
        <button type="submit" class="btn">সংরক্ষণ করুন</button>
        <a href="donor.php" style="margin-left:10px;">তালিকায় ফিরে যান</a>
    </form>
</div>

<?php require_once "includes/footer.php"; ?>
