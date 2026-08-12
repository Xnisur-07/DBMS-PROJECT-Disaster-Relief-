<?php
require_once "config.php";
require_once "includes/auth_check.php";
$active = "dashboard";
require_once "includes/header.php";

// ---------- ড্যাশবোর্ডের জন্য কিছু সামারি কুইরি ----------

$total_families = $conn->query("SELECT COUNT(*) AS cnt FROM Family")->fetch_assoc()['cnt'];
$total_donors    = $conn->query("SELECT COUNT(*) AS cnt FROM Donor")->fetch_assoc()['cnt'];
$total_distributions = $conn->query("SELECT COUNT(*) AS cnt FROM Distribution WHERE Status='Completed'")->fetch_assoc()['cnt'];
$low_stock_items = $conn->query("SELECT COUNT(*) AS cnt FROM Relief_Item WHERE Quantity_Available <= 50")->fetch_assoc()['cnt'];

$high_priority_families = $conn->query(
    "SELECT Family_ID, Relief_Card_No, Head_Name, District, Total_Members, Priority_Level
     FROM Family WHERE Priority_Level = 'High' AND Card_Status='Active'
     ORDER BY Total_Members DESC LIMIT 5"
);
?>

<h2 class="page-title">ড্যাশবোর্ড ওভারভিউ</h2>

<p style="margin-bottom:16px; color:#555;">
    স্বাগতম, <b><?php echo htmlspecialchars($_SESSION['full_name']); ?></b>
    (<?php echo htmlspecialchars($_SESSION['role']); ?>)
    <?php if ($_SESSION['role'] === 'Super_Admin'): ?>
        — <a href="register.php" target="_blank">➕ নতুন স্টাফ/এডমিন অ্যাকাউন্ট তৈরি করুন</a>
    <?php endif; ?>
</p>

<div class="card-grid">
    <div class="card">
        <div class="number"><?php echo $total_families; ?></div>
        <div class="label">মোট নিবন্ধিত পরিবার</div>
    </div>
    <div class="card orange">
        <div class="number"><?php echo $total_donors; ?></div>
        <div class="label">মোট দাতা</div>
    </div>
    <div class="card blue">
        <div class="number"><?php echo $total_distributions; ?></div>
        <div class="label">সম্পন্ন বিতরণ</div>
    </div>
    <div class="card gray">
        <div class="number"><?php echo $low_stock_items; ?></div>
        <div class="label">লো-স্টক আইটেম (⚠️)</div>
    </div>
</div>

<h2 class="page-title">উচ্চ-প্রায়োরিটি পরিবার (সর্বশেষ ৫টি)</h2>
<table>
    <thead>
        <tr>
            <th>কার্ড নং</th>
            <th>প্রধানের নাম</th>
            <th>জেলা</th>
            <th>সদস্য সংখ্যা</th>
            <th>প্রায়োরিটি</th>
        </tr>
    </thead>
    <tbody>
        <?php if ($high_priority_families->num_rows > 0): ?>
            <?php while ($row = $high_priority_families->fetch_assoc()): ?>
                <tr>
                    <td><?php echo htmlspecialchars($row['Relief_Card_No']); ?></td>
                    <td><?php echo htmlspecialchars($row['Head_Name']); ?></td>
                    <td><?php echo htmlspecialchars($row['District']); ?></td>
                    <td><?php echo $row['Total_Members']; ?></td>
                    <td><span class="badge badge-high">High</span></td>
                </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr><td colspan="5">কোনো উচ্চ-প্রায়োরিটি পরিবার পাওয়া যায়নি।</td></tr>
        <?php endif; ?>
    </tbody>
</table>

<?php require_once "includes/footer.php"; ?>
