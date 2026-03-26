<?php
error_reporting(0);
require_once "dbconfig.php";

function addColIfMissing($conn, $table, $col, $def) {
    $res = mysqli_query($conn, "SHOW COLUMNS FROM `$table` LIKE '$col'");
    if ($res && mysqli_num_rows($res) > 0) {
        echo "<li>ℹ️ Already exists: <b>$col</b></li>";
        return;
    }
    $sql = "ALTER TABLE `$table` ADD COLUMN `$col` $def";
    if (mysqli_query($conn, $sql)) {
        echo "<li>✅ Added: <b>$col</b></li>";
    } else {
        echo "<li>❌ Failed: <b>$col</b> - " . htmlspecialchars(mysqli_error($conn)) . "</li>";
    }
}

echo "<h2>Marks Card Migration</h2><ul>";
addColIfMissing($conn, 'education_details', 'marks_card_10th', "VARCHAR(255) NULL");
addColIfMissing($conn, 'education_details', 'marks_card_11th', "VARCHAR(255) NULL");
addColIfMissing($conn, 'education_details', 'marks_card_12th', "VARCHAR(255) NULL");
echo "</ul><p><b style='color:green;'>✅ Migration complete. You may close this page.</b></p>";

// Also ensure the upload directory exists
$dir = __DIR__ . '/uploads/marks_cards';
if (!is_dir($dir)) {
    if (mkdir($dir, 0755, true)) {
        echo "<p>✅ Created uploads/marks_cards directory.</p>";
    } else {
        echo "<p>⚠️ Could not create uploads/marks_cards directory – please create it manually.</p>";
    }
} else {
    echo "<p>ℹ️ uploads/marks_cards directory already exists.</p>";
}
?>
