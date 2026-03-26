<?php
$conn = new mysqli("localhost", "root", "", "ssfgc_temp");
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}


?>
