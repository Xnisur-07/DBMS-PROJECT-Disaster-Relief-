<?php
require_once "config.php";
require_once "includes/auth_check.php";
$active = "search";
require_once "includes/header.php";

$type = $_GET['type'] ?? 'family';
$id   = trim($_GET['id'] ?? '');
$data = null;
$searched = ($id !== '');

if ($searched) {
    if ($type === 'family') {
        // Family_ID (সংখ্যা) অথবা Relief_Card_No (টেক্সট) দুটো দিয়েই খোঁজা যাবে
        $stmt = $conn->prepare(
            "SELECT * FROM Family WHERE Family_ID = ? OR Relief_Card_No = ?"
        );
        $numeric_id = is_numeric($id) ? intval($id) : 0;
        $stmt->bind_param("is", $numeric_id, $id);
        $stmt->execute();
        $data = $stmt->get_result()->fetch_assoc();

        // পরিবার পাওয়া গেলে তার সদস্যদের তালিকাও আনা হচ্ছে
        $members = null;
        if ($data) {
            $mstmt = $conn->prepare("SELECT * FROM Family_Member WHERE Family_ID = ?");
            $mstmt->bind_param("i", $data['Family_ID']);
            $mstmt->execute();
            $members = $mstmt->get_result();
        }
    } elseif ($type === 'volunteer') {
        $stmt = $conn->prepare(
            "SELECT v.*, c.Camp_Name FROM Volunteer v
             LEFT JOIN Camp c ON v.Camp_No = c.Camp_No
             WHERE v.Volunteer_ID = ?"
        );
        $numeric_id = is_numeric($id) ? intval($id) : 0;
        $stmt->bind_param("i", $numeric_id);
        $stmt->execute();
        $data = $stmt->get_result()->fetch_assoc();
    } elseif ($type === 'camp') {
        $stmt = $conn->prepare("SELECT * FROM Camp WHERE Camp_No = ?");
        $stmt->bind_param("s", $id);
        $stmt->execute();
        $data = $stmt->get_result()->fetch_assoc();
    }
}
?>

<h2 class="page-title">ID দিয়ে সার্চ করুন</h2>

<div class="search-box">
    <form method="get">
        <label>কী দিয়ে খুঁজবেন:</label>
        <select name="type">
            <option value="family" <?php echo $type == 'family' ? 'selected' : ''; ?>>পরিবার (Family_ID / Card No)</option>
            <option value="volunteer" <?php echo $type == 'volunteer' ? 'selected' : ''; ?>>ভলান্টিয়ার (Volunteer_ID)</option>
            <option value="camp" <?php echo $type == 'camp' ? 'selected' : ''; ?>>ক্যাম্প (Camp_No)</option>
        </select>
        <input type="text" name="id" placeholder="যেমন: 1 অথবা RC-2026-0001 অথবা CMP-001"
               value="<?php echo htmlspecialchars($id); ?>">
        <button type="submit" class="btn">খুঁজুন</button>
    </form>
</div>

<?php if ($searched): ?>
    <?php if (!$data): ?>
        <div class="alert-error">এই ID/নং দিয়ে কোনো তথ্য পাওয়া যায়নি।</div>
    <?php else: ?>

        <?php if ($type === 'family'): ?>
            <div class="detail-box">
                <h3 style="margin-bottom:10px;">পরিবারের তথ্য</h3>
                <div class="detail-row"><div class="d-label">Family ID</div><div class="d-value"><?php echo $data['Family_ID']; ?></div></div>
                <div class="detail-row"><div class="d-label">রিলিফ কার্ড নং</div><div class="d-value"><?php echo htmlspecialchars($data['Relief_Card_No']); ?></div></div>
                <div class="detail-row"><div class="d-label">প্রধানের নাম</div><div class="d-value"><?php echo htmlspecialchars($data['Head_Name']); ?></div></div>
                <div class="detail-row"><div class="d-label">মোবাইল</div><div class="d-value"><?php echo htmlspecialchars($data['Mobile_No']); ?></div></div>
                <div class="detail-row"><div class="d-label">জেলা / উপজেলা</div><div class="d-value"><?php echo htmlspecialchars($data['District'].' / '.$data['Upazila']); ?></div></div>
                <div class="detail-row"><div class="d-label">মোট সদস্য</div><div class="d-value"><?php echo $data['Total_Members']; ?></div></div>
                <div class="detail-row"><div class="d-label">বাড়ির ক্ষতি</div><div class="d-value"><?php echo htmlspecialchars($data['House_Damage_Level']); ?></div></div>
                <div class="detail-row"><div class="d-label">প্রায়োরিটি</div><div class="d-value"><?php echo htmlspecialchars($data['Priority_Level']); ?></div></div>
                <div class="detail-row"><div class="d-label">কার্ড স্ট্যাটাস</div><div class="d-value"><?php echo htmlspecialchars($data['Card_Status']); ?></div></div>
            </div>

            <?php if ($members && $members->num_rows > 0): ?>
                <h3 style="margin:16px 0 8px;">পরিবারের সদস্যরা</h3>
                <table>
                    <thead><tr><th>নাম</th><th>সম্পর্ক</th><th>বয়স</th><th>লিঙ্গ</th><th>বিশেষ অবস্থা</th></tr></thead>
                    <tbody>
                        <?php while ($m = $members->fetch_assoc()): ?>
                            <tr>
                                <td><?php echo htmlspecialchars($m['Name']); ?></td>
                                <td><?php echo htmlspecialchars($m['Relation_To_Head']); ?></td>
                                <td><?php echo $m['Age']; ?></td>
                                <td><?php echo htmlspecialchars($m['Gender']); ?></td>
                                <td>
                                    <?php
                                    $flags = [];
                                    if ($m['Is_Pregnant']) $flags[] = 'গর্ভবতী';
                                    if ($m['Is_Lactating']) $flags[] = 'স্তন্যদানকারী';
                                    if ($m['Is_Disabled']) $flags[] = 'প্রতিবন্ধী';
                                    if ($m['Is_Child']) $flags[] = 'শিশু';
                                    echo $flags ? htmlspecialchars(implode(', ', $flags)) : '—';
                                    ?>
                                </td>
                            </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            <?php endif; ?>

        <?php elseif ($type === 'volunteer'): ?>
            <div class="detail-box">
                <h3 style="margin-bottom:10px;">ভলান্টিয়ারের তথ্য</h3>
                <div class="detail-row"><div class="d-label">Volunteer ID</div><div class="d-value"><?php echo $data['Volunteer_ID']; ?></div></div>
                <div class="detail-row"><div class="d-label">নাম</div><div class="d-value"><?php echo htmlspecialchars($data['Name']); ?></div></div>
                <div class="detail-row"><div class="d-label">ফোন</div><div class="d-value"><?php echo htmlspecialchars($data['Phone']); ?></div></div>
                <div class="detail-row"><div class="d-label">দায়িত্ব</div><div class="d-value"><?php echo htmlspecialchars($data['Responsible_For']); ?></div></div>
                <div class="detail-row"><div class="d-label">ক্যাম্প</div><div class="d-value"><?php echo htmlspecialchars($data['Camp_Name'] ?? $data['Camp_No'] ?? '—'); ?></div></div>
                <div class="detail-row"><div class="d-label">স্ট্যাটাস</div><div class="d-value"><?php echo htmlspecialchars($data['Status']); ?></div></div>
            </div>

        <?php elseif ($type === 'camp'): ?>
            <div class="detail-box">
                <h3 style="margin-bottom:10px;">ক্যাম্পের তথ্য</h3>
                <div class="detail-row"><div class="d-label">Camp No</div><div class="d-value"><?php echo htmlspecialchars($data['Camp_No']); ?></div></div>
                <div class="detail-row"><div class="d-label">নাম</div><div class="d-value"><?php echo htmlspecialchars($data['Camp_Name']); ?></div></div>
                <div class="detail-row"><div class="d-label">অবস্থান</div><div class="d-value"><?php echo htmlspecialchars($data['Location']); ?></div></div>
                <div class="detail-row"><div class="d-label">ধারণক্ষমতা</div><div class="d-value"><?php echo htmlspecialchars($data['Capacity']); ?></div></div>
                <div class="detail-row"><div class="d-label">ইনচার্জ</div><div class="d-value"><?php echo htmlspecialchars($data['In_Charge_Name']); ?></div></div>
                <div class="detail-row"><div class="d-label">স্ট্যাটাস</div><div class="d-value"><?php echo htmlspecialchars($data['Status']); ?></div></div>
            </div>
        <?php endif; ?>

    <?php endif; ?>
<?php endif; ?>

<?php require_once "includes/footer.php"; ?>
