<?php
session_start();
require_once "dbconfig.php";

// (Optional) Add admin authentication later – for now, allow all because admin.php is public
// If you add an admin login, uncomment and adjust the condition below:
// if (!isset($_SESSION['admin_logged_in']) || $_SESSION['admin_logged_in'] !== true) {
//     header('Content-Type: application/json');
//     echo json_encode(['success' => false, 'error' => 'Unauthorized']);
//     exit;
// }

$key = $_POST['key'] ?? '';
$value = $_POST['value'] ?? '';

if ($key === 'enable_12th_section') {
    $value = ($value == 1) ? '1' : '0';
    $stmt = $conn->prepare("UPDATE settings SET value = ? WHERE `key` = ?");
    $stmt->bind_param("ss", $value, $key);
    $success = $stmt->execute();
    $stmt->close();
    header('Content-Type: application/json');
    echo json_encode(['success' => $success]);
} else {
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'error' => 'Invalid key']);
}
$conn->close();
?>