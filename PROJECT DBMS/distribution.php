<?php
require_once "config.php";
require_once "includes/auth_check.php";
$active = "distribution";
require_once "includes/header.php";

// একাধিক টেবিল JOIN করে অর্থবহ তথ্য বের করা হচ্ছে
$sql = "
    SELECT d.Distribution_ID, f.Head_Name, f.Relief_Card_No, rp.Package_Name,
           v.Name AS Volunteer_Name, d.Camp_No, d.Distribution_Date, d.Status
    FROM Distribution d
    JOIN Family f ON d.Family_ID = f.Family_ID
    JOIN Relief_Package rp ON d.Package_ID = rp.Package_ID
    JOIN Volunteer v ON d.Volunteer_ID = v.Volunteer_ID
    ORDER BY d.Distribution_Date DESC, d.Distribution_ID DESC
";
$result = $conn->query($sql);
?>

<h2 class="page-title">বিতরণের তথ্য</h2>

<table>
    <thead>
        <tr>
            <th>পরিবার</th>
            <th>কার্ড নং</th>
            <th>প্যাকেজ</th>
            <th>ভলান্টিয়ার</th>
            <th>ক্যাম্প</th>
            <th>তারিখ</th>
            <th>স্ট্যাটাস</th>
        </tr>
    </thead>
    <tbody>
        <?php if ($result->num_rows > 0): ?>
            <?php while ($row = $result->fetch_assoc()): ?>
                <tr>
                    <td><?php echo htmlspecialchars($row['Head_Name']); ?></td>
                    <td><?php echo htmlspecialchars($row['Relief_Card_No']); ?></td>
                    <td><?php echo htmlspecialchars($row['Package_Name']); ?></td>
                    <td><?php echo htmlspecialchars($row['Volunteer_Name']); ?></td>
                    <td><?php echo htmlspecialchars($row['Camp_No']); ?></td>
                    <td><?php echo htmlspecialchars($row['Distribution_Date']); ?></td>
                    <td>
                        <?php
                        $s = $row['Status'];
                        $cls = $s == 'Completed' ? 'badge-active' : ($s == 'Pending' ? 'badge-medium' : 'badge-inactive');
                        ?>
                        <span class="badge <?php echo $cls; ?>"><?php echo $s; ?></span>
                    </td>
                </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr><td colspan="7">কোনো বিতরণের তথ্য পাওয়া যায়নি।</td></tr>
        <?php endif; ?>
    </tbody>
</table>

<?php require_once "includes/footer.php"; ?>
