<?php
require_once "config.php";

// শুধুমাত্র Super_Admin এবং Staff রোল ডিলিট করতে পারবে
$allowed_roles = ['Super_Admin', 'Staff'];
require_once "includes/auth_check.php";

$id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if ($id > 0) {
    // Volunteer_ID FK হিসেবে Distribution টেবিলে RESTRICT করা আছে,
    // তাই যদি সেই ভলান্টিয়ার কোনো Distribution-এ যুক্ত থাকেন, ডিলিট ব্যর্থ হবে।
    $stmt = $conn->prepare("DELETE FROM Volunteer WHERE Volunteer_ID = ?");
    $stmt->bind_param("i", $id);

    if ($stmt->execute()) {
        header("Location: volunteer.php?deleted=1");
    } else {
        header("Location: volunteer.php?delete_error=1");
    }
    $stmt->close();
    exit;
}

header("Location: volunteer.php");
exit;
?>
