<?php
error_reporting(0);
header('Content-Type: application/json');
include 'config.php';

if ($_SERVER['REQUEST_METHOD'] != 'POST') {
    echo json_encode(['success' => false, 'message' => 'Invalid request']);
    exit;
}

$id = isset($_POST['id_pengaduan']) ? intval($_POST['id_pengaduan']) : 0;
$status = isset($_POST['status']) ? $_POST['status'] : '';

if ($id <= 0 || $status == '') {
    echo json_encode(['success' => false, 'message' => 'Missing parameters']);
    exit;
}

$stmt = $conn->prepare("UPDATE pengaduan SET status = ? WHERE id_pengaduan = ?");
$stmt->bind_param("si", $status, $id);

if ($stmt->execute()) {
    echo json_encode(['success' => true, 'message' => 'Status updated']);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}
