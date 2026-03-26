<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once "dbconfig.php";
require_once "test.php";

echo "<h2>Email Format Migration Script</h2>";
echo "<p>This script converts plaintext emails in admission_info and education_details into encrypted emails to fix the JOIN issues.</p>";

// 1. Fix admission_info table
echo "<h3>Processing admission_info</h3>";
$result = $conn->query("SELECT email FROM admission_info");
$ai_count = 0;
while ($row = $result->fetch_assoc()) {
    $email = $row['email'];
    // Check if it's already base64 (encrypted emails end with = or have no @)
    if (strpos($email, '@') !== false) {
        $encryptedEmail = encryptEmail($email);
        $stmt = $conn->prepare("UPDATE admission_info SET email = ? WHERE email = ?");
        $stmt->bind_param("ss", $encryptedEmail, $email);
        if ($stmt->execute()) {
            echo "Migrated: $email -> $encryptedEmail <br>";
            $ai_count++;
        } else {
            echo "Error migrating $email: " . $stmt->error . "<br>";
        }
        $stmt->close();
    }
}
echo "<b>Total admission_info rows updated: $ai_count</b><br><br>";


// 2. Fix education_details table
echo "<h3>Processing education_details</h3>";
$result = $conn->query("SELECT email FROM education_details");
$ed_count = 0;
while ($row = $result->fetch_assoc()) {
    $email = $row['email'];
    // Check if it's already base64 (encrypted emails end with = or have no @)
    if (strpos($email, '@') !== false) {
        $encryptedEmail = encryptEmail($email);
        $stmt = $conn->prepare("UPDATE education_details SET email = ? WHERE email = ?");
        $stmt->bind_param("ss", $encryptedEmail, $email);
        if ($stmt->execute()) {
            echo "Migrated: $email -> $encryptedEmail <br>";
            $ed_count++;
        } else {
            echo "Error migrating $email: " . $stmt->error . "<br>";
        }
        $stmt->close();
    }
}
echo "<b>Total education_details rows updated: $ed_count</b><br><br>";


// 3. Fix other_information table
echo "<h3>Processing other_information</h3>";
$result = $conn->query("SELECT email FROM other_information");
$oi_count = 0;
while ($row = $result->fetch_assoc()) {
    $email = $row['email'];
    // Check if it's already base64 (encrypted emails end with = or have no @)
    if (strpos($email, '@') !== false) {
        $encryptedEmail = encryptEmail($email);
        $stmt = $conn->prepare("UPDATE other_information SET email = ? WHERE email = ?");
        $stmt->bind_param("ss", $encryptedEmail, $email);
        if ($stmt->execute()) {
            echo "Migrated: $email -> $encryptedEmail <br>";
            $oi_count++;
        } else {
            echo "Error migrating $email: " . $stmt->error . "<br>";
        }
        $stmt->close();
    }
}
echo "<b>Total other_information rows updated: $oi_count</b><br><br>";

echo "<h3>Migration Complete!</h3>";
echo "<a href='admin.php'>Go back to Admin Dashboard</a>";
?>
