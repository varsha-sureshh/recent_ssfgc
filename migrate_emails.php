<?php
require 'dbconfig.php';
require 'test.php';

$query = "SELECT email FROM education_details WHERE email NOT LIKE '=%'";
$result = $conn->query($query);
$count = 0;

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        $raw_email = $row["email"];
        if (strpos($raw_email, '@') !== false) {
            $encryptedEmail = encryptEmail($raw_email);
            
            // Check if encrypted record already exists
            $check = $conn->query("SELECT * FROM education_details WHERE email='" . $encryptedEmail . "'");
            if ($check->num_rows == 0) {
                $conn->query("UPDATE education_details SET email='$encryptedEmail' WHERE email='$raw_email'");
                $count++;
            } else {
                // Remove the unencrypted duplicate
                $conn->query("DELETE FROM education_details WHERE email='$raw_email'");
            }
        }
    }
}
echo "Migrated $count records in education_details\n";
?>
